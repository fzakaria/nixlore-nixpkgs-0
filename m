From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mysql-workbench: move overrides to package.nix
Date: Tue, 03 Feb 2026 00:38:25 +0000
Message-ID: <485676.rc2756605305@nixpkgs.nixlore.dev>
In-Reply-To: <485676.patch.aadbe33f9e1a@nixpkgs.nixlore.dev>
References: <485676@nixpkgs.nixlore.dev> <485676.patch.aadbe33f9e1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485676#discussion_r2756605305
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/my/mysql-workbench/package.nix b/pkgs/by-name/my/mysql-workbench/package.nix
> @@ -41,6 +41,8 @@
>  }:
>  
>  let
> +  gdal' = gdal.override { libmysqlclient = mysql80; };
> +

```suggestion
```
