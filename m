From: "proux01" <proux01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages: add coqWithPackages/coqWithPackages' functions
Date: Wed, 14 Jan 2026 10:10:58 +0000
Message-ID: <444257.rc2689800811@nixpkgs.nixlore.dev>
In-Reply-To: <444257.patch.a776193f6bc7@nixpkgs.nixlore.dev>
References: <444257@nixpkgs.nixlore.dev> <444257.patch.a776193f6bc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444257#discussion_r2689800811
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/coq-packages.nix b/pkgs/top-level/coq-packages.nix
> @@ -302,39 +313,39 @@ rec {
> [...]
> -  coq_8_15 = mkCoq "8.15" { };
> -  coq_8_16 = mkCoq "8.16" { };
> -  coq_8_17 = mkCoq "8.17" { };
> -  coq_8_18 = mkCoq "8.18" { };
> -  coq_8_19 = mkCoq "8.19" { };
> -  coq_8_20 = mkCoq "8.20" { };
> -  coq_9_0 = mkCoq "9.0" rocqPackages_9_0;
> -  coq_9_1 = mkCoq "9.1" rocqPackages_9_1;

Maybe the `mkCoq` function can be removed since it's no longer used?
