From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlivePackages: add mainProgram to all packages with a single binary
Date: Sun, 17 May 2026 18:36:05 +0000
Message-ID: <521238.c4472119656@nixpkgs.nixlore.dev>
In-Reply-To: <521238@nixpkgs.nixlore.dev>
References: <521238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521238#issuecomment-4472119656
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> env var $NIX_MAIN_PROGRAM

https://github.com/NixOS/nixpkgs/blob/f82b37fc300e68835b3b674cd0bdd571d2e0d2d9/doc/release-notes/rl-2511.section.md?plain=1#L389
https://github.com/NixOS/nixpkgs/blob/f82b37fc300e68835b3b674cd0bdd571d2e0d2d9/pkgs/stdenv/generic/make-derivation.nix#L934

And seems only used by https://github.com/NixOS/nixpkgs/blob/f82b37fc300e68835b3b674cd0bdd571d2e0d2d9/pkgs/by-name/ve/versionCheckHook/hook.sh#L44
https://github.com/NixOS/nixpkgs/blob/f82b37fc300e68835b3b674cd0bdd571d2e0d2d9/doc/hooks/versionCheckHook.section.md?plain=1#L32
