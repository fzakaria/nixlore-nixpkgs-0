From: "NANASHI0X74" <NANASHI0X74@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dirlock: init at 0-unstable-2026-09-16
Date: Thu, 17 Sep 2026 17:51:41 +0000
Message-ID: <564027.rc4039878481@nixpkgs.nixlore.dev>
In-Reply-To: <564027.rc4039007812@nixpkgs.nixlore.dev>
References: <564027@nixpkgs.nixlore.dev> <564027.rc4039007812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564027#discussion_r4039878481
X-GitHub-Login: NANASHI0X74
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/dirlock/package.nix b/pkgs/by-name/di/dirlock/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +  ];
> +
> +  buildInputs = [
> +    openssl
> +    systemd

Builds with systemdLibs
