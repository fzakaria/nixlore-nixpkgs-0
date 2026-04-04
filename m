From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidndk-pkgs: add aarch64-darwin support
Date: Sat, 04 Apr 2026 14:06:18 +0000
Message-ID: <505820.rc3035620610@nixpkgs.nixlore.dev>
In-Reply-To: <505820.r4058539031@nixpkgs.nixlore.dev>
References: <505820@nixpkgs.nixlore.dev> <505820.r4058539031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505820#discussion_r3035620610
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix b/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix
> @@ -30,6 +30,9 @@ let
>        x86_64-unknown-linux-gnu = {
>          double = "linux-x86_64";
>        };
> +      arm64-apple-darwin = {
> +        double = "darwin-x86_64";

Let's add a comment explaining this is not a typo but rather deliberate on our part due to the unexpected directory layout for the universal binaries.

I don't think this `ndkBuildInfoFun` mechanism properly reflects the universal binary aspect, but it's not obvious to me how to handle that and I guess that's not this PR's problem anyway.
