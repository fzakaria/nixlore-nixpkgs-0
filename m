From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hunspellDicts.de_{DE,AT,CH}: switch source from j3e to LibreOffice
Date: Sun, 29 Nov 2026 00:14:15 +0000
Message-ID: <594283.rc4729365160@nixpkgs.nixlore.dev>
In-Reply-To: <594283.patch.46b3d3aeb294@nixpkgs.nixlore.dev>
References: <594283@nixpkgs.nixlore.dev> <594283.patch.46b3d3aeb294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594283#discussion_r4729365160
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hu/hunspell/dictionaries.nix b/pkgs/by-name/hu/hunspell/dictionaries.nix
> @@ -783,24 +738,57 @@ let
> [...]
>        shortName = "de-ch";
> -      shortDescription = "German (Switzerland)";
>        dictFileName = "de_CH";
> +      srcFileName = "de_CH_frami";
> +      shortDescription = "German (Switzerland)";
> +      readmeFile = "README_de_DE_frami.txt";
> +      sourceRoot = "de";
> +      license = with lib.licenses; [

```suggestion
      license = with lib.licenses; OR [
```
