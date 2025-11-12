From: "Golbinex" <Golbinex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] adguardhome: 0.107.65 -> 0.107.69
Date: Wed, 12 Nov 2025 22:50:57 +0000
Message-ID: <461052.rc2520053888@nixpkgs.nixlore.dev>
In-Reply-To: <461052.patch.065da26e0778@nixpkgs.nixlore.dev>
References: <461052@nixpkgs.nixlore.dev> <461052.patch.065da26e0778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461052#discussion_r2520053888
X-GitHub-Login: Golbinex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ad/adguardhome/package.nix b/pkgs/by-name/ad/adguardhome/package.nix
> @@ -9,23 +9,23 @@
> [...]
>    };
>  
> -  vendorHash = "sha256-spBMVSZhiM0R5tf8dhZD+N4ucFZ9Wno9Y+BhZMdzQRM=";
> +  vendorHash = "sha256-qee3ifDDR1U23VZAu0gj1CPPaDrSQfwfrKte1OUZPlE=";
>  
>    dashboard = buildNpmPackage {
>      inherit (finalAttrs) src;
>      name = "dashboard";

```suggestion
    inherit (finalAttrs) src version;
    pname = "adguardhome-dashboard";
```
Should fix automatic updates.
