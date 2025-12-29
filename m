From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mlx-vlm: 0.3.3 -> 0.3.9
Date: Mon, 29 Dec 2025 17:06:21 +0000
Message-ID: <468778.rc2651396554@nixpkgs.nixlore.dev>
In-Reply-To: <468778.patch.57b0d543a25d@nixpkgs.nixlore.dev>
References: <468778@nixpkgs.nixlore.dev> <468778.patch.57b0d543a25d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468778#discussion_r2651396554
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mlx-vlm/default.nix b/pkgs/development/python-modules/mlx-vlm/default.nix
> @@ -92,7 +91,7 @@ buildPythonPackage rec {
>    meta = {
>      description = "Inference and fine-tuning of Vision Language Models (VLMs) on your Mac using MLX";
>      homepage = "https://github.com/Blaizzy/mlx-vlm";
> -    changelog = "https://github.com/Blaizzy/mlx-vlm/releases/tag/v${version}";
> +    changelog = "https://github.com/Blaizzy/mlx-vlm/releases/tag/${src.tag}";
>      license = lib.licenses.mit;
>      maintainers = with lib.maintainers; [ GaetanLepage ];

add meta.platforms?
