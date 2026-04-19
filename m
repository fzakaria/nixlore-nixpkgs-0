From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caffeine: Build from source
Date: Sun, 19 Apr 2026 17:45:50 +0000
Message-ID: <470804.rc3107248037@nixpkgs.nixlore.dev>
In-Reply-To: <470804.patch.ff3a83476cde@nixpkgs.nixlore.dev>
References: <470804@nixpkgs.nixlore.dev> <470804.patch.ff3a83476cde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470804#discussion_r3107248037
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/caffeine/package.nix b/pkgs/by-name/ca/caffeine/package.nix
> @@ -1,28 +1,50 @@
> [...]
> -  src = fetchurl {
> -    url = "https://github.com/IntelliScape/caffeine/releases/download/${finalAttrs.version}/Caffeine.dmg";
> -    hash = "sha256-GtNMMpmgyGaHPE/rQyw+ERhjda229DxfSBrp1G0G1yM=";
> +  src = fetchFromGitHub {
> +    owner = "IntelliScape";
> +    repo = "caffeine";
> +    tag = "${finalAttrs.version}";
> +    sha256 = "sha256-AmBPY5ZVWBq2ZesNvvJ/Do5XgPjb5R1ESNJm7tx0M6k=";

```suggestion
    hash = "sha256-AmBPY5ZVWBq2ZesNvvJ/Do5XgPjb5R1ESNJm7tx0M6k=";
```
