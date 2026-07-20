From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/userborn: manage /etc/sub{u,g}id
Date: Mon, 20 Jul 2026 15:26:28 +0000
Message-ID: <508608.rc3615447398@nixpkgs.nixlore.dev>
In-Reply-To: <508608.rc3608242401@nixpkgs.nixlore.dev>
References: <508608@nixpkgs.nixlore.dev> <508608.rc3608242401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508608#discussion_r3615447398
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/userborn.nix b/nixos/modules/services/system/userborn.nix
> @@ -229,6 +320,20 @@ in
>            ) passwordFiles
>          )
>        ))
> +
> +      (lib.mkIf needsSubIdBind (
> +        # Empty regular-file bind targets for the real subuid/subgid.

Yeah this seems to work well, pushed the branch to do this now, PTAL.
