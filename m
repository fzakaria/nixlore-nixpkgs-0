From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Autorecon: init at 0-unstable-2025-11-16
Date: Tue, 01 Sep 2026 02:44:49 +0000
Message-ID: <525356.rc3900296600@nixpkgs.nixlore.dev>
In-Reply-To: <525356.rc3886976714@nixpkgs.nixlore.dev>
References: <525356@nixpkgs.nixlore.dev> <525356.rc3886976714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525356#discussion_r3900296600
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autorecon/package.nix b/pkgs/by-name/au/autorecon/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +  smbclient-ng,
> +  net-snmp,
> +}:
> +# the following optional deps are not packaged in nix
> +# oscanner
> +# oracle-scanner
> +# svwar
> +# tnscmd10g

Not completely sure, but I think the intention was to move these comments either inside `propagatedBuildInputs` or `dependencies` to more clearly indicate if it's a missing package or a missing python package.
