From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mlx-lm: enable on linux
Date: Wed, 14 Jan 2026 01:29:14 +0000
Message-ID: <479853.rc2688630141@nixpkgs.nixlore.dev>
In-Reply-To: <479853.patch.6fdb06f1eda4@nixpkgs.nixlore.dev>
References: <479853@nixpkgs.nixlore.dev> <479853.patch.6fdb06f1eda4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479853#discussion_r2688630141
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mlx-lm/default.nix b/pkgs/development/python-modules/mlx-lm/default.nix
> @@ -1,5 +1,6 @@
>  {
>    lib,
> +  stdenv,

Unused?
