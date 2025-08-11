From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] etcd_3_5: 3.5.21 -> 3.5.22
Date: Mon, 11 Aug 2025 13:56:23 +0000
Message-ID: <430176.rc2266859356@nixpkgs.nixlore.dev>
In-Reply-To: <430176.patch.6c2897852656@nixpkgs.nixlore.dev>
References: <430176@nixpkgs.nixlore.dev> <430176.patch.6c2897852656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430176#discussion_r2266859356
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/etcd/3_5/default.nix b/pkgs/servers/etcd/3_5/default.nix
> @@ -29,11 +29,13 @@ let
>      description = "Distributed reliable key-value store for the most critical data of a distributed system";
>      license = licenses.asl20;
>      homepage = "https://etcd.io/";
> -    maintainers = with maintainers; [ offline ];
> +    maintainers = with maintainers; [

Did we drop @offline on purpose?
