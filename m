From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] szurubooru: 2.5-unstable-2025-07-19 -> 2.5-unstable-2026-07-25
Date: Mon, 13 Jul 2026 16:30:26 +0000
Message-ID: <532402.rc3572372734@nixpkgs.nixlore.dev>
In-Reply-To: <532402.patch.a0a29c9ac6af@nixpkgs.nixlore.dev>
References: <532402@nixpkgs.nixlore.dev> <532402.patch.a0a29c9ac6af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532402#discussion_r3572372734
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/szurubooru/server.nix b/pkgs/servers/web-apps/szurubooru/server.nix
> @@ -21,6 +21,7 @@ let
>          };
>          doCheck = false;
>        });
> +      sqlalchemy = self.sqlalchemy_1_3;

(alternatively the downgrade could be done here)
