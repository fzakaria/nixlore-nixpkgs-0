From: "Elec3137" <Elec3137@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/foot: add option xdg.serverAutostart, don't hardcode package
Date: Tue, 03 Mar 2026 19:12:15 +0000
Message-ID: <493708.rc2880016314@nixpkgs.nixlore.dev>
In-Reply-To: <493708.rc2879881745@nixpkgs.nixlore.dev>
References: <493708@nixpkgs.nixlore.dev> <493708.rc2879881745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493708#discussion_r2880016314
X-GitHub-Login: Elec3137
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/foot/default.nix b/nixos/modules/programs/foot/default.nix
> @@ -48,6 +48,10 @@ in
>        };
>      };
>  
> +    serverAutostart = lib.mkEnableOption "starting the foot server via xdg-autostart";
> +
> +    defaultTerminal = lib.mkEnableOption "foot as the default for terminal-exec";

That would make sense to me. I'd do that after other problems are resolved.
