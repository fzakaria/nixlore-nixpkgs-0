From: "buckley310" <buckley310@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/brave: system-wide brave module/options
Date: Tue, 17 Feb 2026 02:59:11 +0000
Message-ID: <469315.rc2814760428@nixpkgs.nixlore.dev>
In-Reply-To: <469315.rc2814754550@nixpkgs.nixlore.dev>
References: <469315@nixpkgs.nixlore.dev> <469315.rc2814754550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469315#discussion_r2814760428
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/brave.nix b/nixos/modules/programs/brave.nix
> @@ -0,0 +1,120 @@
> [...]
> +      text = builtins.toJSON cfg.initialPrefs;
> +    };
> +  };
> +
> +in
> +{
> +  options.programs.brave = {
> +    enable = lib.mkEnableOption "Enable Brave browser";

(`mkEnableOption` automatically adds "Whether to enable" at the beginning)
