From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] voxtype: add HIP variant
Date: Wed, 09 Sep 2026 12:05:58 +0000
Message-ID: <557139.rc3968120827@nixpkgs.nixlore.dev>
In-Reply-To: <557139.patch.3bf333d7d465@nixpkgs.nixlore.dev>
References: <557139@nixpkgs.nixlore.dev> <557139.patch.3bf333d7d465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557139#discussion_r3968120827
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/voxtype/package.nix b/pkgs/by-name/vo/voxtype/package.nix
> @@ -173,7 +195,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      downloadPage = "https://voxtype.io/download/";
>      changelog = "https://github.com/peteonrails/voxtype/releases/tag/v${finalAttrs.version}";
>      license = lib.licenses.mit;
> -    maintainers = with lib.maintainers; [ DuskyElf ];
> +    maintainers = with lib.maintainers; [
> +      DuskyElf
> +      pbek

Add that in a separate commit too please.
