From: "Darks1de42" <Darks1de42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Autorecon: init at 0-unstable-2025-11-16
Date: Sat, 29 Aug 2026 20:19:24 +0000
Message-ID: <525356.rc3887584884@nixpkgs.nixlore.dev>
In-Reply-To: <525356.rc3886976714@nixpkgs.nixlore.dev>
References: <525356@nixpkgs.nixlore.dev> <525356.rc3886976714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525356#discussion_r3887584884
X-GitHub-Login: Darks1de42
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

these deps are not available in python and nixpkgs.
