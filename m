From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssh-askpass: init at 10.2.p1
Date: Thu, 15 Jan 2026 20:10:58 +0000
Message-ID: <478773.rc2695802335@nixpkgs.nixlore.dev>
In-Reply-To: <478773.rc2695563703@nixpkgs.nixlore.dev>
References: <478773@nixpkgs.nixlore.dev> <478773.rc2695563703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478773#discussion_r2695802335
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openssh-askpass/package.nix b/pkgs/by-name/op/openssh-askpass/package.nix
> @@ -0,0 +1,32 @@
> +{
> +  lib,
> +  stdenv,
> +  openssh,
> +  gtk3,
> +  pkg-config,
> +}:
> +stdenv.mkDerivation rec {

yep, exactly
