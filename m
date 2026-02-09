From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] downkyicore: init at 1.0.23
Date: Mon, 09 Feb 2026 17:45:28 +0000
Message-ID: <483252.rc2783795866@nixpkgs.nixlore.dev>
In-Reply-To: <483252.patch.358f36a564f5@nixpkgs.nixlore.dev>
References: <483252@nixpkgs.nixlore.dev> <483252.patch.358f36a564f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483252#discussion_r2783795866
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/downkyicore/package.nix b/pkgs/by-name/do/downkyicore/package.nix
> @@ -0,0 +1,138 @@
> [...]
> +    openssl
> +    zlib
> +    lttng-ust_2_12
> +    (lib.getLib stdenv.cc.cc)
> +  ];
> +
> +  runtimeDeps = lib.optionals stdenv.hostPlatform.isLinux (
> +    with xorg;

The xorg packageset was removed in the meantime. I think many packages are just available outside of it where all other packages are.
