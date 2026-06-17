From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tests/systemd-xdg-autostart: init
Date: Wed, 17 Jun 2026 05:21:51 +0000
Message-ID: <522341.rc3425745166@nixpkgs.nixlore.dev>
In-Reply-To: <522341.patch.1924ff9d5509@nixpkgs.nixlore.dev>
References: <522341@nixpkgs.nixlore.dev> <522341.patch.1924ff9d5509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522341#discussion_r3425745166
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-xdg-autostart.nix b/nixos/tests/systemd-xdg-autostart.nix
> @@ -0,0 +1,297 @@
> [...]
> +    { lib, ... }:
> +    {
> +      name = "systemd-xdg-autostart-basic";
> +      meta.maintainers = [ lib.maintainers.limwa ];
> +
> +      nodes.machine =
> +        { pkgs, ... }:
> +        let

It looks like more can go into common, which should reduce the amount of boilerplate. It's hard to spot the differences between each test.
