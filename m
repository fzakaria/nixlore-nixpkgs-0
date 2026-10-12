From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.flashinfer-python: 0.6.4 -> 0.7.1
Date: Mon, 12 Oct 2026 13:35:08 +0000
Message-ID: <526691.rc4248616841@nixpkgs.nixlore.dev>
In-Reply-To: <526691.patch.16ab6ece83e6@nixpkgs.nixlore.dev>
References: <526691@nixpkgs.nixlore.dev> <526691.patch.16ab6ece83e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526691#discussion_r4248616841
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flashinfer-python/default.nix b/pkgs/development/python-modules/flashinfer-python/default.nix
> @@ -111,7 +200,10 @@ buildPythonPackage (finalAttrs: {
> [...]
>      '';
>      license = lib.licenses.asl20;
> +    mainProgram = "flashinfer";
> +    teams = [ lib.teams.cuda ];
>      maintainers = with lib.maintainers; [
> +      GaetanLepage
>        breakds
>        daniel-fahey

Maybe we also remove the most inactive other maintainer?
