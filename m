From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fio-plot: 1.1.16
Date: Tue, 19 Aug 2025 18:54:27 +0000
Message-ID: <435004.rc2286077608@nixpkgs.nixlore.dev>
In-Reply-To: <435004.patch.a477a2ce9730@nixpkgs.nixlore.dev>
References: <435004@nixpkgs.nixlore.dev> <435004.patch.a477a2ce9730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435004#discussion_r2286077608
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/fio-plot/package.nix b/pkgs/by-name/fi/fio-plot/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  lib,
> +  fetchFromGitHub,
> +  fio,
> +  python3,
> +}:
> +
> +let
> +  fio_plot = python3.pkgs.fio_plot;

```suggestion
  fio_plot = python3Packages.fio_plot;
```
