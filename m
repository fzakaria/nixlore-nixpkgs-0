From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] various: move to by-name
Date: Thu, 21 Aug 2025 15:50:38 +0000
Message-ID: <435514.rc2291478695@nixpkgs.nixlore.dev>
In-Reply-To: <435514.patch.c84f5de7b1fb@nixpkgs.nixlore.dev>
References: <435514@nixpkgs.nixlore.dev> <435514.patch.c84f5de7b1fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435514#discussion_r2291478695
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/webkit2-sharp/package.nix b/pkgs/by-name/we/webkit2-sharp/package.nix
> @@ -7,7 +7,7 @@
>    libxslt,
>    mono,
>    pkg-config,
> -  webkitgtk,
> +  webkitgtk_4_0,

is vulnerable and not built on Hydra; @emilazy would drop as a result.
