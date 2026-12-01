From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pelican-wings: 1.0.0-rc.3 -> 1.0.0-rc.4 & pelican-panel: add option to enable plugins
Date: Tue, 01 Dec 2026 12:27:27 +0000
Message-ID: <596019.rc4754064650@nixpkgs.nixlore.dev>
In-Reply-To: <596019.patch.1578546ba8dd@nixpkgs.nixlore.dev>
References: <596019@nixpkgs.nixlore.dev> <596019.patch.1578546ba8dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596019#discussion_r4754064650
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/pelican-panel/package.nix b/pkgs/by-name/pe/pelican-panel/package.nix
> @@ -44,10 +45,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>      vendorHash = "sha256-dljZJ800563NHufyXrJfD/TLGRtyVrc0LYQp1Cr7eRY=";
>    };
>  
> -  patches = [
> -    # Disable plugin page until support was added in NixOS module
> -    ./disable-plugin-page.patch
> -  ];
> +  # Disable plugin page until support was added in NixOS module

```suggestion
  # Disable plugin page until support is added in NixOS module
```
old typo(?):
