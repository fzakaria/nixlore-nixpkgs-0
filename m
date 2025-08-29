From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.torch: 2.7.1 -> 2.8.0
Date: Fri, 29 Aug 2025 23:26:51 +0000
Message-ID: <431973.rc2311655039@nixpkgs.nixlore.dev>
In-Reply-To: <431973.patch.ab2d7e401689@nixpkgs.nixlore.dev>
References: <431973@nixpkgs.nixlore.dev> <431973.patch.ab2d7e401689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431973#discussion_r2311655039
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/source/default.nix b/pkgs/development/python-modules/torch/source/default.nix
> @@ -144,6 +145,8 @@ let
>          "10.1a"
>          "12.0"
>          "12.0a"
> +        "12.1"
> +        "12.1a"

Missing `10.3` and `10.3a`: https://github.com/pytorch/pytorch/commit/36acaaae3fb008955320484a8650761e31ce97ad
