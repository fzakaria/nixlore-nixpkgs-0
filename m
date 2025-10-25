From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos-rebuild-ng: support using nix-output-monitor
Date: Sat, 25 Oct 2025 15:21:21 +0000
Message-ID: <455383.rc2462907642@nixpkgs.nixlore.dev>
In-Reply-To: <455383.rc2462193093@nixpkgs.nixlore.dev>
References: <455383@nixpkgs.nixlore.dev> <455383.rc2462193093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455383#discussion_r2462907642
X-GitHub-Login: philiptaron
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

Sounds good, I'll remove.
