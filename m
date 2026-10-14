From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Cloudquery plugins architecture
Date: Wed, 14 Oct 2026 11:05:23 +0000
Message-ID: <573125.rc4269953742@nixpkgs.nixlore.dev>
In-Reply-To: <573125.patch.37f53dcfa006@nixpkgs.nixlore.dev>
References: <573125@nixpkgs.nixlore.dev> <573125.patch.37f53dcfa006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573125#discussion_r4269953742
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cloudquery/package.nix b/pkgs/by-name/cl/cloudquery/package.nix
> @@ -5,58 +5,230 @@
> [...]
> +kind: destination
> +spec:
> +  name: postgresql
> +  path: "${postgresPlugin}/bin/cloudquery-destination-postgresql"
> +  registry: local
> +  spec:
> +    connection_string: "postgres://localhost/test"
> +EOF

Please replace heredocs with `writeText`
