From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pelican-panel: init, nixos/tests/pelican-panel: init, nixos/pelican-wings: init, pelican-panel: init at 1.0.0-rc.2, pelican-wings: init at 1.0.0-rc.1
Date: Fri, 30 Oct 2026 07:11:41 +0000
Message-ID: <524420.rc4421275256@nixpkgs.nixlore.dev>
In-Reply-To: <524420.rc4419357527@nixpkgs.nixlore.dev>
References: <524420@nixpkgs.nixlore.dev> <524420.rc4419357527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524420#discussion_r4421275256
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/pelican-panel.nix b/nixos/modules/services/misc/pelican-panel.nix
> @@ -0,0 +1,349 @@
> [...]
> +
> +      caddy = {
> +        enable = mkDefault true;
> +
> +        globalConfig = mkDefault ''
> +          auto_https off
> +          admin off
> +        '';

I agree with the modularity, I'd also like that, but I think that should be a separate PR? idk, maybe should add the beginnings of that so that we don't have to make breaking changes later.
