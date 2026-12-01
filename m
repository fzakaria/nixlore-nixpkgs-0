From: "timoschwarzer" <timoschwarzer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moodle: fix module and package for Moodle 5.1+
Date: Tue, 01 Dec 2026 15:35:15 +0000
Message-ID: <527493.rc4756599309@nixpkgs.nixlore.dev>
In-Reply-To: <527493.rc4530549966@nixpkgs.nixlore.dev>
References: <527493@nixpkgs.nixlore.dev> <527493.rc4530549966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527493#discussion_r4756599309
X-GitHub-Login: timoschwarzer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/moodle.nix b/nixos/modules/services/web-apps/moodle.nix
> @@ -325,20 +325,29 @@ in
> [...]
> -              Options -Indexes
> -              DirectoryIndex index.php
> -            </Directory>
> -          '';
> -        }
> +        (
> +          let
> +            documentRoot =

Rebased and fixed
