From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lonkero: init at 3.7.3
Date: Sun, 20 Sep 2026 04:22:36 +0000
Message-ID: <565079.rc4056099634@nixpkgs.nixlore.dev>
In-Reply-To: <565079.patch.9f33e9a812f2@nixpkgs.nixlore.dev>
References: <565079@nixpkgs.nixlore.dev> <565079.patch.9f33e9a812f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565079#discussion_r4056099634
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/lonkero/package.nix b/pkgs/by-name/lo/lonkero/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +  doInstallCheck = true;
> +
> +  env = {
> +    ZSTD_SYS_USE_PKG_CONFIG = true;
> +    DO_NOT_FORMAT = "true";
> +  };
> +
> +  doCheck = false;

Why? Enable or add comment pls
