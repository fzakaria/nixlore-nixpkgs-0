From: "bew" <bew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rofi: 1.7.9.1 -> 2.0.0
Date: Sat, 06 Sep 2025 20:54:27 +0000
Message-ID: <440189.rc2328362393@nixpkgs.nixlore.dev>
In-Reply-To: <440189.patch.dd27811d3faa@nixpkgs.nixlore.dev>
References: <440189@nixpkgs.nixlore.dev> <440189.patch.dd27811d3faa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440189#discussion_r2328362393
X-GitHub-Login: bew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pass/rofi-pass.nix b/pkgs/tools/security/pass/rofi-pass.nix
> @@ -13,7 +13,6 @@
>    gawk,
>    gnused,
>    # wayland-only deps
> -  rofi-wayland,

can't comment below, but you should move `rofi` out of the `x11-only deps` section
