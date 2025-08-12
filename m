From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Contracts RFC 189
Date: Tue, 12 Aug 2025 10:37:58 +0000
Message-ID: <432529.rc2269432850@nixpkgs.nixlore.dev>
In-Reply-To: <432529.rc2267102929@nixpkgs.nixlore.dev>
References: <432529@nixpkgs.nixlore.dev> <432529.rc2267102929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432529#discussion_r2269432850
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
> @@ -47,6 +47,10 @@
>    ./config/xdg/sounds.nix
>    ./config/xdg/terminal-exec.nix
>    ./config/zram.nix
> +  ./contracts/default.nix

Also the usual escape hatch of adding defaultText does not work here. There should be an equivalent defaultType 😅
