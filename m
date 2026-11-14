From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proton-cachyos-bin: init at 11.0-20261015
Date: Sat, 14 Nov 2026 02:23:56 +0000
Message-ID: <587937.rc4570906846@nixpkgs.nixlore.dev>
In-Reply-To: <587937.patch.8a08a3234dd0@nixpkgs.nixlore.dev>
References: <587937@nixpkgs.nixlore.dev> <587937.patch.8a08a3234dd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587937#discussion_r4570906846
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proton-cachyos-bin/package.nix b/pkgs/by-name/pr/proton-cachyos-bin/package.nix
> @@ -0,0 +1,51 @@
> +{
> +  lib,
> +  mkProtonBinDerivation,
> +  proton-bin-update-script,
> +  fetchzip,
> +}:
> +mkProtonBinDerivation (finalAttrs: {
> +  steamDisplayName = "CachyOS-Proton";

```suggestion
  steamDisplayName = "Proton-CachyOS";
```

To go in line with upstream
