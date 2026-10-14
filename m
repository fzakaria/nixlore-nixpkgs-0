From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.flashinfer-python: 0.6.4 -> 0.7.1
Date: Wed, 14 Oct 2026 23:16:06 +0000
Message-ID: <526691.rc4277287074@nixpkgs.nixlore.dev>
In-Reply-To: <526691.rc4248616841@nixpkgs.nixlore.dev>
References: <526691@nixpkgs.nixlore.dev> <526691.rc4248616841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526691#discussion_r4277287074
X-GitHub-Login: GaetanLepage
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

Sure, done.
