From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netcdf-mpi: migrate override to by-name to reduce merge conflicts
Date: Tue, 24 Nov 2026 14:57:24 +0000
Message-ID: <592562.rc4681890335@nixpkgs.nixlore.dev>
In-Reply-To: <592562.patch.5c739d598104@nixpkgs.nixlore.dev>
References: <592562@nixpkgs.nixlore.dev> <592562.patch.5c739d598104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592562#discussion_r4681890335
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netcdf-mpi/package.nix b/pkgs/by-name/ne/netcdf-mpi/package.nix
> @@ -0,0 +1,8 @@
> +{
> +  netcdf,
> +  hdf5-mpi,
> +}:

Please use the following pattern:

```suggestion
  ...
}@args:
```
Also exercised at e.g `hdf5-mpi/package.nix`.
