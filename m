From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] etcd_3_4: 3.4.28 -> 3.4.37
Date: Mon, 11 Aug 2025 13:55:33 +0000
Message-ID: <430420.rc2266856941@nixpkgs.nixlore.dev>
In-Reply-To: <430420.patch.4201d698d30f@nixpkgs.nixlore.dev>
References: <430420@nixpkgs.nixlore.dev> <430420.patch.4201d698d30f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430420#discussion_r2266856941
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/etcd/3_4/default.nix b/pkgs/servers/etcd/3_4/default.nix
> @@ -6,33 +6,41 @@
> [...]
> +  meta = {
>      description = "Distributed reliable key-value store for the most critical data of a distributed system";
> -    license = licenses.asl20;
> +    downloadPage = "https://github.com/etcd-io/etcd/";
> +    license = lib.licenses.asl20;
>      homepage = "https://etcd.io/";
> -    maintainers = with maintainers; [ offline ];
> +    maintainers = with lib.maintainers; [ ];

Did we drop @offline on purpose?
