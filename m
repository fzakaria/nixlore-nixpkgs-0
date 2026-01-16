From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/alsa: add bluetooth support
Date: Fri, 16 Jan 2026 19:44:58 +0000
Message-ID: <475100.rc2699760157@nixpkgs.nixlore.dev>
In-Reply-To: <475100.patch.c64766acea7b@nixpkgs.nixlore.dev>
References: <475100@nixpkgs.nixlore.dev> <475100.patch.c64766acea7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475100#discussion_r2699760157
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/bluez-alsa/package.nix b/pkgs/by-name/bl/bluez-alsa/package.nix
> @@ -16,6 +16,8 @@
>    readline,
>    sbc,
>    python3,
> +  systemdSupport ? true,
> +  systemd,

Can we use systemdLibs here?
