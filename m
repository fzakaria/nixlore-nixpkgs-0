From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mlflow{,-server}: fix server startup and missing UI
Date: Tue, 19 May 2026 11:20:11 +0000
Message-ID: <519345.rc3265848606@nixpkgs.nixlore.dev>
In-Reply-To: <519345.patch.cb52e5fc59df@nixpkgs.nixlore.dev>
References: <519345@nixpkgs.nixlore.dev> <519345.patch.cb52e5fc59df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519345#discussion_r3265848606
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mlflow/default.nix b/pkgs/development/python-modules/mlflow/default.nix
> @@ -34,71 +31,49 @@
> [...]
> -  src = fetchFromGitHub {
> -    owner = "mlflow";
> -    repo = "mlflow";
> -    tag = "v${version}";
> -    hash = "sha256-Oe6nBnnOz7MvGUNCcCGhHl6ZbyDfAhQ0LlfMBF4p6Hc=";
> +  format = "wheel";
> +
> +  src = fetchPypi {

please document why the wheel is chosen
