From: "philocalyst" <philocalyst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fixing the vega CLI "Jq not found" error
Date: Sun, 26 Apr 2026 20:29:08 +0000
Message-ID: <513730.rc3144112872@nixpkgs.nixlore.dev>
In-Reply-To: <513730.rc3144083544@nixpkgs.nixlore.dev>
References: <513730@nixpkgs.nixlore.dev> <513730.rc3144083544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513730#discussion_r3144112872
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vega-cli/package.nix b/pkgs/by-name/ve/vega-cli/package.nix
> @@ -72,6 +72,9 @@ buildNpmPackage (finalAttrs: {
>      description = "Command line tools for the Vega visualization grammar";
>      homepage = "https://vega.github.io/vega/";
>      license = lib.licenses.bsd3;
> -    maintainers = with lib.maintainers; [ pyrox0 ];
> +    maintainers = with lib.maintainers; [
> +      pyrox0

Thanks bro thanks
