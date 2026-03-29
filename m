From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kicad: 9.0.8 -> 10.0.0
Date: Sun, 29 Mar 2026 18:59:14 +0000
Message-ID: <502580.rc3006626812@nixpkgs.nixlore.dev>
In-Reply-To: <502580.patch.322ae18d9862@nixpkgs.nixlore.dev>
References: <502580@nixpkgs.nixlore.dev> <502580.patch.322ae18d9862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502580#discussion_r3006626812
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kicad/base.nix b/pkgs/by-name/ki/kicad/base.nix
> @@ -179,6 +182,9 @@ stdenv.mkDerivation (finalAttrs: {
>      # This would otherwise cause a linking requirement for mbedtls.
>      (nng.override { mbedtlsSupport = false; })
>    ]
> +  ++ optionals (stdenv.hostPlatform.isLinux) [

These parentheses are totally not needed here.
