From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/river: init, kwm: init at 0.3.0, kwim: init at 0.2.0
Date: Tue, 20 Oct 2026 05:04:29 +0000
Message-ID: <550395.rc4321635966@nixpkgs.nixlore.dev>
In-Reply-To: <550395.patch.f584f3e323f6@nixpkgs.nixlore.dev>
References: <550395@nixpkgs.nixlore.dev> <550395.patch.f584f3e323f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550395#discussion_r4321635966
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/river-classic.nix b/nixos/modules/programs/wayland/river-classic.nix
> @@ -0,0 +1,87 @@
> [...]
> +    enable = lib.mkEnableOption "river-classic, a dynamic tiling Wayland compositor";
> +
> +    package =
> +      lib.mkPackageOption pkgs "river-classic" {
> +        nullable = true;
> +        extraDescription = ''
> +          If the package is not overridable with `xwaylandSupport`, then the module option
> +          {option}`xwayland` will have no effect.

TIL you could do this with {option}
