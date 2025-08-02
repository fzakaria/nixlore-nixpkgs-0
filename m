From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etcd_3_6: init 3.6.4
Date: Sat, 02 Aug 2025 19:48:02 +0000
Message-ID: <430436.rc2249372964@nixpkgs.nixlore.dev>
In-Reply-To: <430436.r3081211041@nixpkgs.nixlore.dev>
References: <430436@nixpkgs.nixlore.dev> <430436.r3081211041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430436#discussion_r2249372964
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/etcd/3_6/default.nix b/pkgs/servers/etcd/3_6/default.nix
> @@ -0,0 +1,114 @@
> [...]
> +
> +  env = {
> +    CGO_ENABLED = 0;
> +  };
> +
> +  meta = {
> +    description = "Distributed reliable key-value store for the most critical data of a distributed system";
> +    downloadPage = "https://github.com/etcd-io/etcd";

Uhh not sure but isn't `homepage` more widely used?
