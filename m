From: "faukah" <faukah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ncro: init at 2.4.0; init module
Date: Sun, 04 Oct 2026 11:10:22 +0000
Message-ID: <533027.rc4177222882@nixpkgs.nixlore.dev>
In-Reply-To: <533027.rc4171400311@nixpkgs.nixlore.dev>
References: <533027@nixpkgs.nixlore.dev> <533027.rc4171400311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533027#discussion_r4177222882
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ncro.nix b/nixos/modules/services/networking/ncro.nix
> @@ -0,0 +1,166 @@
> [...]
> +
> +        A {manpage}`systemd.socket(5)` unit `ncro.socket` is created automatically.
> +        The listen address is taken from {option}`services.ncro.settings.server.listen`
> +        if set, defaulting to `:8080`.
> +      '';
> +    };
> +
> +    package = lib.mkPackageOption pkgs "nh" { };

whoops. ☠️
