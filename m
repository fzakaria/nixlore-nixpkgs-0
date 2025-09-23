From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ionic-cli: init at 7.2.1
Date: Tue, 23 Sep 2025 13:23:52 +0000
Message-ID: <445463.rc2372327726@nixpkgs.nixlore.dev>
In-Reply-To: <445463.patch.93a611e793d6@nixpkgs.nixlore.dev>
References: <445463@nixpkgs.nixlore.dev> <445463.patch.93a611e793d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445463#discussion_r2372327726
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/io/ionic-cli/package.nix b/pkgs/by-name/io/ionic-cli/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  '';
> +
> +  npmDepsHash = "sha256-Nu4AWwFaGBakGAxUNllx4etUm4H5ygxAeMs1RWhzRQQ=";
> +
> +  dontNpmBuild = true;
> +
> +  meta = {
> +    description = "The Ionic command line interface (CLI) is your go-to tool for developing Ionic apps.";

```suggestion
    description = "Your go-to tool for developing Ionic apps";
```
