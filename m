From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-fhsenv-bubblewrap: use `hostPlatform.is64bit` for `$out/usr/lib`
Date: Thu, 11 Dec 2025 00:41:37 +0000
Message-ID: <469758.c3639534333@nixpkgs.nixlore.dev>
In-Reply-To: <469758@nixpkgs.nixlore.dev>
References: <469758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469758#issuecomment-3639534333
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm happy to switch to a more explicit implementation like:
> ```nix
> if stdenv.hostPlatform.is64bit then "lib64" else "lib"
> ```

Pushed this for now, as `hostPlatform.libDir` seems to be causing too much friction.

(For reference, the _original_ version of this PR is at https://github.com/NixOS/nixpkgs/commit/41aac80b6c0555045da04b700370a4af7ecd5cb6)
