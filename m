From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etcd_3_6: init 3.6.4
Date: Sat, 02 Aug 2025 20:14:45 +0000
Message-ID: <430436.rc2249380647@nixpkgs.nixlore.dev>
In-Reply-To: <430436.rc2249372964@nixpkgs.nixlore.dev>
References: <430436@nixpkgs.nixlore.dev> <430436.rc2249372964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430436#discussion_r2249380647
X-GitHub-Login: superherointj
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

The `downloadPage` is the source location the software is being downloaded from. (GitHub in this case) I mainly use this copy and paste to visit the downloadPage.
The homepage of `etcd` would be: `https://etcd.io/`
