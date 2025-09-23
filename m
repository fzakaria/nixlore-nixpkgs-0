From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] orbstack: init at 2.0.3-19876
Date: Tue, 23 Sep 2025 18:16:11 +0000
Message-ID: <441982.rc2373112688@nixpkgs.nixlore.dev>
In-Reply-To: <441982.patch.51785d8f0c33@nixpkgs.nixlore.dev>
References: <441982@nixpkgs.nixlore.dev> <441982.patch.51785d8f0c33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441982#discussion_r2373112688
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/orbstack/package.nix b/pkgs/by-name/or/orbstack/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +  stdenvNoCC,
> +  fetchurl,
> +  _7zz,
> +}:
> +let
> +  inherit (stdenvNoCC.hostPlatform) system;
> +  version = "2.0.1-19784";
> +  version' = lib.replaceString "-" "_" version;

```suggestion
```
