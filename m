From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etcd_3_6: init 3.6.4
Date: Mon, 11 Aug 2025 17:25:33 +0000
Message-ID: <430436.rc2267503082@nixpkgs.nixlore.dev>
In-Reply-To: <430436.rc2267302666@nixpkgs.nixlore.dev>
References: <430436@nixpkgs.nixlore.dev> <430436.rc2267302666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430436#discussion_r2267503082
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/etcd/3_6/default.nix b/pkgs/servers/etcd/3_6/default.nix
> @@ -0,0 +1,134 @@
> [...]
> +  };
> +
> +  meta = {
> +    description = "Distributed reliable key-value store for the most critical data of a distributed system";
> +    downloadPage = "https://github.com/etcd-io/etcd";
> +    license = lib.licenses.asl20;
> +    homepage = "https://etcd.io/";
> +    maintainers = with lib.maintainers; [ dtomvan ];

> BTW, since you are working on etcd all the time, why not also add yourself as maintainer?

I've ran into issues:
  - https://github.com/NixOS/nixpkgs/pull/418565#issuecomment-2993110801
