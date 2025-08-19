From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fio-plot: 1.1.16
Date: Tue, 19 Aug 2025 18:50:11 +0000
Message-ID: <435004.rc2286069206@nixpkgs.nixlore.dev>
In-Reply-To: <435004.patch.3c20fe3b7352@nixpkgs.nixlore.dev>
References: <435004@nixpkgs.nixlore.dev> <435004.patch.3c20fe3b7352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435004#discussion_r2286069206
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fio_plot/default.nix b/pkgs/development/python-modules/fio_plot/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +}:
> +
> +python.pkgs.buildPythonPackage rec {
> +  pname = "fio_plot";
> +  version = "1.1.16";
> +
> +  pyproject = true;
> +  build-system = [ python.pkgs.setuptools ];

```suggestion
  build-system = [ setuptools ];
```
