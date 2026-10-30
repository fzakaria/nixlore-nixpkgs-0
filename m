From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkmanager: fix system CA path
Date: Fri, 30 Oct 2026 01:35:33 +0000
Message-ID: <579209.rc4419640342@nixpkgs.nixlore.dev>
In-Reply-To: <579209.patch.015ace422930@nixpkgs.nixlore.dev>
References: <579209@nixpkgs.nixlore.dev> <579209.patch.015ace422930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579209#discussion_r4419640342
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/networkmanager/package.nix b/pkgs/by-name/ne/networkmanager/package.nix
> @@ -109,6 +109,7 @@ stdenv.mkDerivation (finalAttrs: {
>      # System paths
>      "--sysconfdir=/etc"
>      "--localstatedir=/var"
> +    "-Dsystem_ca_path=/etc/ssl/certs/ca-certificates.crt"

nit: use `lib.mesonOption`
