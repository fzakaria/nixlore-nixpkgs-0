From: "Darks1de42" <Darks1de42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Autorecon: init at 0-unstable-2025-11-16
Date: Thu, 27 Aug 2026 18:47:32 +0000
Message-ID: <525356.rc3874861268@nixpkgs.nixlore.dev>
In-Reply-To: <525356.rc3871233990@nixpkgs.nixlore.dev>
References: <525356@nixpkgs.nixlore.dev> <525356.rc3871233990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525356#discussion_r3874861268
X-GitHub-Login: Darks1de42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autorecon/package.nix b/pkgs/by-name/au/autorecon/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +  smbmap,
> +  sslscan,
> +}:
> +# the following optional deps are not packaged in nix
> +# oscanner
> +# oracle-scanner
> +# redis-tools
> +# smbclient smbclient-ng?

Thanks added smbclient-ng
