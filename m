From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samrewritten: 202008-unstable-2025-03-11 -> 20250802.1
Date: Sun, 31 Aug 2025 15:15:03 +0000
Message-ID: <438243.rc2312509836@nixpkgs.nixlore.dev>
In-Reply-To: <438243.patch.7c2bf912e956@nixpkgs.nixlore.dev>
References: <438243@nixpkgs.nixlore.dev> <438243.patch.7c2bf912e956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438243#discussion_r2312509836
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/samrewritten/package.nix b/pkgs/by-name/sa/samrewritten/package.nix
> @@ -1,52 +1,58 @@
> [...]
> +    tag = finalAttrs.version;
> +    hash = "sha256-41fBafFmYW8uGICpIJtSnXDP+KV3uVInxm0op40V/tc=";
>    };
>  
> -  makeFlags = [ "PREFIX=$(out)" ];
> +  cargoHash = "sha256-Px/TlR3BhiFCv73v06VNq0/W0bQM/ORRE/9ndv5hbpY=";
> +
> +  doCheck = false;

please document why
