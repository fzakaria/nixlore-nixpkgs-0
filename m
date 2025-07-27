From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/immich: add support for VectorChord
Date: Sun, 27 Jul 2025 09:37:39 +0000
Message-ID: <428568.rc2233886191@nixpkgs.nixlore.dev>
In-Reply-To: <428568.patch.a9c17c34b1ca@nixpkgs.nixlore.dev>
References: <428568@nixpkgs.nixlore.dev> <428568.patch.a9c17c34b1ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428568#discussion_r2233886191
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
> @@ -248,27 +261,55 @@ in
>            ensureClauses.login = true;
>          }
>        ];
> -      extensions = ps: with ps; [ pgvecto-rs ];
> +      extensions =
> +        ps:
> +        [ ps.pgvecto-rs ]

Is this supposed to be enabled unconditionally?
