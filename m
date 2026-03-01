From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exo: 1.0.67 -> 1.0.68
Date: Sun, 01 Mar 2026 10:10:31 +0000
Message-ID: <494174.rc2868760353@nixpkgs.nixlore.dev>
In-Reply-To: <494174.rc2868624236@nixpkgs.nixlore.dev>
References: <494174@nixpkgs.nixlore.dev> <494174.rc2868624236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494174#discussion_r2868760353
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/exo/package.nix b/pkgs/by-name/ex/exo/package.nix
> @@ -74,21 +84,8 @@ let
> [...]
> -    src = old.src.override {
> -      rev = "96699e6dadb13b82b28285bb131a0741997d19ae";
> -      tag = null;
> -      hash = "sha256-L1ws8XA8VhR18pRuRGbVal/yEfJaFNW8QzS16C1dFpE=";
> -    };
> -    meta = old.meta // {
> -      changelog = "https://github.com/ml-explore/mlx-lm/releases/tag/v0.30.5";
> +      fetcherVersion = 1;

EDIT: you need to additionally set `npmDepsFetcherVersion accordingly. TIL.
