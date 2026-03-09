From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.torchcodec: inherit cudaSupport from torch
Date: Mon, 09 Mar 2026 22:25:07 +0000
Message-ID: <498205.rc2908249411@nixpkgs.nixlore.dev>
In-Reply-To: <498205.patch.fee78689e3a9@nixpkgs.nixlore.dev>
References: <498205@nixpkgs.nixlore.dev> <498205.patch.fee78689e3a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498205#discussion_r2908249411
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchcodec/default.nix b/pkgs/development/python-modules/torchcodec/default.nix
> @@ -161,6 +160,9 @@ buildPythonPackage rec {
>      homepage = "https://github.com/meta-pytorch/torchcodec";
>      changelog = "https://github.com/meta-pytorch/torchcodec/releases/tag/${src.tag}";
>      license = lib.licenses.bsd3;
> -    maintainers = with lib.maintainers; [ GaetanLepage ];
> +    maintainers = with lib.maintainers; [
> +      GaetanLepage
> +      caniko
> +    ];

Please move this change to its own commit: `python3Packages.torchcodec: add caniko to maintainers`.
