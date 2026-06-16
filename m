From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] homebox: 0.25.0 -> 0.26.2
Date: Tue, 16 Jun 2026 10:58:18 +0000
Message-ID: <532071.rc3420156240@nixpkgs.nixlore.dev>
In-Reply-To: <532071.rc3419035679@nixpkgs.nixlore.dev>
References: <532071@nixpkgs.nixlore.dev> <532071.rc3419035679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532071#discussion_r3420156240
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/homebox.nix b/nixos/modules/services/web-apps/homebox.nix
> @@ -61,6 +61,14 @@ in
>          '';
>        };
>      };
> +    pepperFile = mkOption {

I think just `secretFile` is a bit to generic, but I like the idea of explicitely stating that it should be secret.
