From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zapret2: init module
Date: Sun, 09 Aug 2026 16:50:54 +0000
Message-ID: <512297.rc3744526564@nixpkgs.nixlore.dev>
In-Reply-To: <512297.patch.6c74807efcf5@nixpkgs.nixlore.dev>
References: <512297@nixpkgs.nixlore.dev> <512297.patch.6c74807efcf5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512297#discussion_r3744526564
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/zapret2.nix b/nixos/modules/services/networking/zapret2.nix
> @@ -0,0 +1,560 @@
> [...]
> +            file = lib.mkOption {
> +              type = lib.types.path;
> +              default = "/var/lib/zapret2/${config.name}-hosts.txt";
> +              defaultText = "/var/lib/zapret2/‹name›-hosts.txt";
> +              description = ''
> +                The file where the automatic host list is saved. This path must
> +                be writable by the user Zapret2 runs as (by default, it uses a
> +                dynamic user, so it must be in {file}`/var/lib/zapret2`).

"must be" -> "should generally be" or similar, "must" is just not true
