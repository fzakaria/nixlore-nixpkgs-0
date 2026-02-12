From: "HHR2020" <HHR2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] clash-verge-rev: 2.4.3 -> 2.4.6; nixos/clash-verge: add group option
Date: Thu, 12 Feb 2026 02:31:35 +0000
Message-ID: <486142.rc2796480639@nixpkgs.nixlore.dev>
In-Reply-To: <486142.rc2789296700@nixpkgs.nixlore.dev>
References: <486142@nixpkgs.nixlore.dev> <486142.rc2789296700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486142#discussion_r2796480639
X-GitHub-Login: HHR2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/clash-verge.nix b/nixos/modules/programs/clash-verge.nix
> @@ -23,6 +23,16 @@
>      serviceMode = lib.mkEnableOption "Service Mode";
>      tunMode = lib.mkEnableOption "Setcap for TUN Mode. DNS settings won't work on this way";
>      autoStart = lib.mkEnableOption "Clash Verge auto launch";
> +    group = lib.mkOption {
> +      type = lib.types.str;
> +      example = "users";
> +      description = ''

They actually dropped maintenance at #428045, but they forgot to change the maintainers of the module.
Then I'll just add a default value "users" to the new "group" option. Also, I'll change the maintainers in the module.
