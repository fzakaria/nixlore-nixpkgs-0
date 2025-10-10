From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fpattern: add darwin support
Date: Fri, 10 Oct 2025 10:53:28 +0000
Message-ID: <450538.rc2419422149@nixpkgs.nixlore.dev>
In-Reply-To: <450538.rc2418630224@nixpkgs.nixlore.dev>
References: <450538@nixpkgs.nixlore.dev> <450538.rc2418630224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450538#discussion_r2419422149
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fp/fpattern/package.nix b/pkgs/by-name/fp/fpattern/package.nix

That's alright!

If it's being used by two derivations, then I'd suggest to keep this as derivation, but build the C source files.

The resulting library should end up in `$out`, whilst the development headers should go into `$dev/include/`.

More about this can be found here: https://nixos.org/manual/nixpkgs/unstable/#sec-multiple-outputs-
