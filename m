From: "cbrxyz" <cbrxyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] byobu: 6.13 -> 6.15
Date: Mon, 01 Jun 2026 23:46:45 +0000
Message-ID: <523438.rc3337783879@nixpkgs.nixlore.dev>
In-Reply-To: <523438.rc3299680511@nixpkgs.nixlore.dev>
References: <523438@nixpkgs.nixlore.dev> <523438.rc3299680511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523438#discussion_r3337783879
X-GitHub-Login: cbrxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/by/byobu/package.nix b/pkgs/by-name/by/byobu/package.nix
> @@ -105,7 +105,7 @@ stdenv.mkDerivation (finalAttrs: {
>      '';
>      license = with lib.licenses; [ gpl3Plus ];

Good catch; addressed in e2e2418e6028.
