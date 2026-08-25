From: "kintrix007" <kintrix007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vlc: init module
Date: Tue, 25 Aug 2026 18:57:15 +0000
Message-ID: <554009.rc3856247865@nixpkgs.nixlore.dev>
In-Reply-To: <554009.rc3839424761@nixpkgs.nixlore.dev>
References: <554009@nixpkgs.nixlore.dev> <554009.rc3839424761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554009#discussion_r3856247865
X-GitHub-Login: kintrix007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/vlc.nix b/nixos/modules/programs/vlc.nix
> @@ -0,0 +1,60 @@
> [...]
> +      package = lib.mkPackageOption pkgs "vlc" { };
> +
> +      chromecast.openFirewall = lib.mkEnableOption ''
> +        Open the default port (8010) in the firewall for Chromecast to work.
> +
> +        Make sure to use the {package}`vlc` package with
> +        `chromecastSupport = true`, which is the default.
> +      '';

Thanks. I realized that `enable` was wrong too because of this.
