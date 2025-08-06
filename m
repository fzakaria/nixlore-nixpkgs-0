From: "Al2Klimov" <Al2Klimov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icingaweb2: 2.12.4 -> 2.12.5
Date: Wed, 06 Aug 2025 09:03:54 +0000
Message-ID: <425796.rc2256477660@nixpkgs.nixlore.dev>
In-Reply-To: <425796.patch.5bc07efc6329@nixpkgs.nixlore.dev>
References: <425796@nixpkgs.nixlore.dev> <425796.patch.5bc07efc6329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425796#discussion_r2256477660
X-GitHub-Login: Al2Klimov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/icingaweb2/default.nix b/pkgs/servers/icingaweb2/default.nix
> @@ -9,13 +9,13 @@
>  
>  stdenvNoCC.mkDerivation rec {
>    pname = "icingaweb2";
> -  version = "2.12.4";
> +  version = "2.12.5";

* This allows to bump PHP 8.3 -> 8.4: https://github.com/Icinga/icingaweb2/pull/5359
