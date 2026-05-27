From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ethercat: add myself as maintainer, fix license, add kernel modules
Date: Wed, 27 May 2026 14:05:34 +0000
Message-ID: <522126.rc3311316951@nixpkgs.nixlore.dev>
In-Reply-To: <522126.patch.af49b2a0b013@nixpkgs.nixlore.dev>
References: <522126@nixpkgs.nixlore.dev> <522126.patch.af49b2a0b013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522126#discussion_r3311316951
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/et/ethercat/package.nix b/pkgs/by-name/et/ethercat/package.nix
> @@ -35,8 +35,14 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    license = with lib.licenses; [
> +      gpl2Only
> +      lgpl21Only
> +    ];
> +    maintainers = with lib.maintainers; [
> +      ninelore
> +      stv0g
> +    ];

There's a typo in the commit message for this change. licen**s**e(s).
