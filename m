From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/river: init, kwm: init at 0.3.0, kwim: init at 0.2.0
Date: Sun, 18 Oct 2026 15:28:34 +0000
Message-ID: <550395.rc4307597648@nixpkgs.nixlore.dev>
In-Reply-To: <550395.patch.08fb2de605ed@nixpkgs.nixlore.dev>
References: <550395@nixpkgs.nixlore.dev> <550395.patch.08fb2de605ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550395#discussion_r4307597648
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kw/kwm/package.nix b/pkgs/by-name/kw/kwm/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +  libxkbcommon,
> +  nix-update-script,
> +  pixman,
> +  pkg-config,
> +  wayland,
> +  wayland-protocols,
> +  wayland-scanner,
> +  zig_0_16,

Can we add a option to compile the config.zon directly into kwm? https://github.com/kewuaa/kwm#compile-time
