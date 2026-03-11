From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] turingdb: init at 1.22
Date: Wed, 11 Mar 2026 13:38:18 +0000
Message-ID: <498707.rc2918432124@nixpkgs.nixlore.dev>
In-Reply-To: <498707.patch.4d2b52ef6dc1@nixpkgs.nixlore.dev>
References: <498707@nixpkgs.nixlore.dev> <498707.patch.4d2b52ef6dc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498707#discussion_r2918432124
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/turingdb/package.nix b/pkgs/by-name/tu/turingdb/package.nix
> @@ -0,0 +1,165 @@
> [...]
> +
> +      Key features:
> +        - 0.1–50 ms query latency for analytical queries on 10 M+ node graphs
> +        - Zero-lock concurrency model (Snapshot Isolation)
> +        - Git-like versioning system for graphs (commit, branch, merge)
> +        - OpenCypher query language support
> +        - S3 connectivity (CONNECT / PUSH / PULL)
> +        - Python SDK with comprehensive API

Nit: I don't believe key features are meant to be here. The first line is IMO, more than enough for a long description.
