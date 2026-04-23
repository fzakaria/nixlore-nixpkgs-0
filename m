From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildBazelPackage: support __structuredAttrs = true
Date: Thu, 23 Apr 2026 09:37:26 +0000
Message-ID: <512134.c4303328444@nixpkgs.nixlore.dev>
In-Reply-To: <512134@nixpkgs.nixlore.dev>
References: <512134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512134#issuecomment-4303328444
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds good to have the proper expansion of the `bazelFlags`.
However, I wonder how that worked before ?

In bant for instance, we have `bazelFlags` set, with two arguments; the compilation would not work if there was only one argument passed (as then `bazel` would complain about the missing argument to `--registry`)

https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/ba/bant/package.nix#L32-L35

... or am I misunderstanding what the goal is here ?
