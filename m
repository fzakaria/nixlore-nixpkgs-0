From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] garage_1: 1.2.0 -> 1.3.0, garage_2: 2.0.0 -> 2.1.0, garage_0_9: remove
Date: Fri, 19 Sep 2025 00:31:34 +0000
Message-ID: <443428.rc2361432138@nixpkgs.nixlore.dev>
In-Reply-To: <443428.rc2361338097@nixpkgs.nixlore.dev>
References: <443428@nixpkgs.nixlore.dev> <443428.rc2361338097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443428#discussion_r2361432138
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2881,13 +2881,7 @@ with pkgs;
> [...]
>      garage
> -    garage_0_9
> -    garage_0_9_4
> -
> -    garage_1_2_0
>      garage_1
> -
> -    garage_2_0_0

Minor release should require no coordination nor downtime. Protocols and data structures should remain the same. https://garagehq.deuxfleurs.fr/documentation/operations/upgrading/

Creating a version for every minor release is a lot of churn and extra work for seemingly little to no gain in my opinion.
