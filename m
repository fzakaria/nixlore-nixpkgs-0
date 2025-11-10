From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use externalPath
Date: Mon, 10 Nov 2025 05:57:54 +0000
Message-ID: <460102.rc2508854567@nixpkgs.nixlore.dev>
In-Reply-To: <460102.patch.5949a1887154@nixpkgs.nixlore.dev>
References: <460102@nixpkgs.nixlore.dev> <460102.patch.5949a1887154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460102#discussion_r2508854567
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/step-ca.nix b/nixos/modules/services/security/step-ca.nix
> @@ -55,12 +55,7 @@ in
> [...]
>        };
>        intermediatePasswordFile = lib.mkOption {
> -        type = lib.types.nullOr (
> -          lib.types.pathWith {
> -            inStore = false;
> -            absolute = true;
> -          }
> -        );

Nit: unnecessary parens here
