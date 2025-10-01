From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arduino-cli: add python3 to its environment
Date: Wed, 01 Oct 2025 08:33:34 +0000
Message-ID: <447649.rc2393842135@nixpkgs.nixlore.dev>
In-Reply-To: <447649.patch.ba0e806e9334@nixpkgs.nixlore.dev>
References: <447649@nixpkgs.nixlore.dev> <447649.patch.ba0e806e9334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447649#discussion_r2393842135
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arduino-cli/package.nix b/pkgs/by-name/ar/arduino-cli/package.nix
> @@ -1,12 +1,14 @@
>  {
> -  lib,

I'm pretty sure it's convention to have `lib` and `stdenv` at the top of the argument list if present (I've been nitted about this before myself) and then the other arguments are roughly in the order in which they are used. Re-ordering the arguments in this PR should probably be avoided.
