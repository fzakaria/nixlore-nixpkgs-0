From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/userborn: manage /etc/sub{u,g}id
Date: Thu, 13 Aug 2026 11:18:58 +0000
Message-ID: <508608.rc3774857015@nixpkgs.nixlore.dev>
In-Reply-To: <508608.rc3696848594@nixpkgs.nixlore.dev>
References: <508608@nixpkgs.nixlore.dev> <508608.rc3696848594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508608#discussion_r3774857015
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/userborn.nix b/nixos/modules/services/system/userborn.nix
> @@ -276,6 +320,19 @@ in
>            ) passwordFiles
>          )
>        ))
> +
> +      (lib.mkIf (immutableEtc && !cfg.static) (

Done
