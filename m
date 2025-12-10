From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] meshtasticd: build from source, nixos/meshtastic: init
Date: Wed, 10 Dec 2025 17:05:00 +0000
Message-ID: <466509.rc2607498585@nixpkgs.nixlore.dev>
In-Reply-To: <466509.rc2607419842@nixpkgs.nixlore.dev>
References: <466509@nixpkgs.nixlore.dev> <466509.rc2607419842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466509#discussion_r2607498585
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/networking/meshtasticd.nix b/nixos/tests/networking/meshtasticd.nix
> @@ -0,0 +1,45 @@
> +{

> Totally make sense. Done! thanks.

Nit: It'd be nice to make the commit title be `nixosTests.meshtasticd: init`, so that CI will build it automatically. Or, if you are a bit lazy, use: `nixosTests.meshtasticd: add to passthru of meshtasticd`.
