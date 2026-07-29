From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode{,-desktop}: 1.18.4 -> 1.18.9
Date: Wed, 29 Jul 2026 07:38:03 +0000
Message-ID: <546440.rc3672008884@nixpkgs.nixlore.dev>
In-Reply-To: <546440.patch.fc6181cbaaf8@nixpkgs.nixlore.dev>
References: <546440@nixpkgs.nixlore.dev> <546440.patch.fc6181cbaaf8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546440#discussion_r3672008884
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
> @@ -25,7 +26,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>      owner = "anomalyco";
>      repo = "opencode";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-tGMO5JktINO8kXAHFQftn+JCrzwvpmNipTa8V0aIfNI=";
> +    hash = "sha256-IgSKccqdmdfyWc+kVcV23FCF07KIOwDSidVLa4djIHE=";

```suggestion
    hash = "sha256-uvKzjPquhjm5OdDdoqexJQfDkN0OOXOW8RbdSka12NQ=";
```
