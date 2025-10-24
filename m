From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos-rebuild-ng: support using nix-output-monitor
Date: Fri, 24 Oct 2025 23:13:22 +0000
Message-ID: <455383.rc2462193093@nixpkgs.nixlore.dev>
In-Reply-To: <455383.patch.d0e571d973c8@nixpkgs.nixlore.dev>
References: <455383@nixpkgs.nixlore.dev> <455383.patch.d0e571d973c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455383#discussion_r2462193093
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/tools.nix b/nixos/modules/installer/tools/tools.nix
> @@ -287,6 +288,14 @@ in
>      '';
>    };
>  
> +  options.system.rebuild.enableNom = lib.mkEnableOption "" // {
> +    default = false;

I think this is the default already.
