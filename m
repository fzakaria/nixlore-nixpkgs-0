From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dirlock: init at 0-unstable-2026-09-16
Date: Thu, 17 Sep 2026 16:03:59 +0000
Message-ID: <564027.rc4039007812@nixpkgs.nixlore.dev>
In-Reply-To: <564027.patch.396ed8227f5f@nixpkgs.nixlore.dev>
References: <564027@nixpkgs.nixlore.dev> <564027.patch.396ed8227f5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564027#discussion_r4039007812
X-GitHub-Login: GraysonTinker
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

Could it be possible to use `systemdLibs` instead?
