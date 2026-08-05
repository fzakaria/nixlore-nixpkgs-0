From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/geoclue2: RFC 42 compliance
Date: Wed, 05 Aug 2026 09:55:02 +0000
Message-ID: <548689.rc3719632959@nixpkgs.nixlore.dev>
In-Reply-To: <548689.rc3716100140@nixpkgs.nixlore.dev>
References: <548689@nixpkgs.nixlore.dev> <548689.rc3716100140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548689#discussion_r3719632959
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/geoclue2.nix b/nixos/modules/services/desktops/geoclue2.nix
> @@ -7,242 +7,339 @@
> [...]
> +
> +            agent.whitelist = lib.mkOption {
> +              type = lib.types.nullOr (lib.types.listOf lib.types.str);
> +              default = [
> +                "gnome-shell"
> +                "io.elementary.desktop.agent-geoclue2"
> +                "sm.puri.Phosh"
> +                "lipstick"

Not sure these are needed, since phosh and lipstick are for mobile linux
