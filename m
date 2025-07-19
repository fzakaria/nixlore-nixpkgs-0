From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] haunt: adopt unmaintained package
Date: Sat, 19 Jul 2025 19:46:29 +0000
Message-ID: <426709.rc2217433899@nixpkgs.nixlore.dev>
In-Reply-To: <426709.rc2217383665@nixpkgs.nixlore.dev>
References: <426709@nixpkgs.nixlore.dev> <426709.rc2217383665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426709#discussion_r2217433899
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/haunt/package.nix b/pkgs/by-name/ha/haunt/package.nix
> @@ -42,9 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
>    '';
>  
>    passthru = {
> -    tests = {
> -      expectVersion = callPackage ./tests/001-test-version.nix { };

It'd hurt in that it would tie the derivation to `haunt.version` and internal program workings for no real benefit since the basic functionality bar was already cleared in the test suite.
