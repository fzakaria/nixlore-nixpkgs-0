From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cubyz: init at 0.4.2
Date: Sun, 26 Oct 2025 01:29:23 +0000
Message-ID: <455683.rc2463151383@nixpkgs.nixlore.dev>
In-Reply-To: <455683@nixpkgs.nixlore.dev>
References: <455683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455683#discussion_r2463151383
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cubyz/assets.nix b/pkgs/by-name/cu/cubyz/assets.nix
> @@ -0,0 +1,25 @@
> [...]
> +    hash = "sha256-adMgfoAlyqRTIO8R42djn6FbLoDpFZDcWQdbm9f0p+A=";
> +  };
> +
> +  buildCommand = ''mkdir -p $out && cp -r $src/* $out'';
> +
> +  meta = {
> +    homepage = "https://github.com/PixelGuys/Cubyz-assets";
> +    description = "The cache for large assets, like music, used by Cubyz. This is separated to reduce the size of the main repository and download times on update.";

```suggestion
    description = "Cache for large assets, like music, used by Cubyz";
```
