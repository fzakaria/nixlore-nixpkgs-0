From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vlc: init module
Date: Sun, 23 Aug 2026 19:44:38 +0000
Message-ID: <554009.rc3839425273@nixpkgs.nixlore.dev>
In-Reply-To: <554009.patch.99f8b143d688@nixpkgs.nixlore.dev>
References: <554009@nixpkgs.nixlore.dev> <554009.patch.99f8b143d688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554009#discussion_r3839425273
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/vlc.nix b/nixos/modules/programs/vlc.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +        Make sure to use the {package}`vlc` package with
> +        `chromecastSupport = true`, which is the default.
> +      '';
> +
> +      plugins = lib.mkOption {
> +        default = [ ];
> +        # TODO: List 2 plugins in the example once there are enough in nixpkgs

haha but oh well 👍🏼
