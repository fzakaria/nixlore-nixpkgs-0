From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] clash-verge-rev: 2.4.3 -> 2.4.6; nixos/clash-verge: add group option
Date: Tue, 10 Feb 2026 17:27:23 +0000
Message-ID: <486142.rc2789296700@nixpkgs.nixlore.dev>
In-Reply-To: <486142.patch.58bcd6a1654c@nixpkgs.nixlore.dev>
References: <486142@nixpkgs.nixlore.dev> <486142.patch.58bcd6a1654c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486142#discussion_r2789296700
X-GitHub-Login: SuperSandro2000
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

What was the default before? Should we set that to preserve backwards compatibility?
