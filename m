From: "Darks1de42" <Darks1de42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Autorecon: init at 0-unstable-2025-11-16
Date: Sat, 29 Aug 2026 10:30:14 +0000
Message-ID: <525356.rc3886326634@nixpkgs.nixlore.dev>
In-Reply-To: <525356.rc3886118265@nixpkgs.nixlore.dev>
References: <525356@nixpkgs.nixlore.dev> <525356.rc3886118265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525356#discussion_r3886326634
X-GitHub-Login: Darks1de42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autorecon/package.nix b/pkgs/by-name/au/autorecon/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +          smbmap
> +          sslscan
> +          redis
> +          smbclient-ng
> +          net-snmp
> +        ]
> +      }
> +  '';

This should be what you mean
