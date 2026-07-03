From: "Darks1de42" <Darks1de42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Autorecon: init at 0-unstable-2025-11-16
Date: Fri, 03 Jul 2026 06:12:21 +0000
Message-ID: <525356.rc3517828865@nixpkgs.nixlore.dev>
In-Reply-To: <525356.rc3515647678@nixpkgs.nixlore.dev>
References: <525356@nixpkgs.nixlore.dev> <525356.rc3515647678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525356#discussion_r3517828865
X-GitHub-Login: Darks1de42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autorecon/package.nix b/pkgs/by-name/au/autorecon/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +      }
> +  '';
> +
> +  pythonImportsCheck = [ "autorecon" ];
> +
> +  meta = {
> +    description = "AutoRecon is a multi-threaded network reconnaissance tool which performs automated enumeration of services. ";
> +    license = lib.licenses.gpl3;

I think it should be gpl3Only since it's from 2007 and has nothing with plus mentioned:
https://github.com/AutoRecon/AutoRecon/blob/main/LICENSE
