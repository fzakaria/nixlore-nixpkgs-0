From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] garage_1: 1.2.0 -> 1.3.0, garage_2: 2.0.0 -> 2.1.0, garage_0_9: remove
Date: Thu, 18 Sep 2025 22:51:17 +0000
Message-ID: <443428.rc2361338097@nixpkgs.nixlore.dev>
In-Reply-To: <443428.patch.74bcd02646fd@nixpkgs.nixlore.dev>
References: <443428@nixpkgs.nixlore.dev> <443428.patch.74bcd02646fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443428#discussion_r2361338097
X-GitHub-Login: yuyuyureka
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

Why were these inherits removed? Upgrading from 2.x to 2.y might require coordination within the cluster, so it probably shouldn't happen implicitly (or at least I would like to choose to do it explicitly).
