From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/alsa: add bluetooth support
Date: Fri, 16 Jan 2026 23:17:27 +0000
Message-ID: <475100.rc2700305613@nixpkgs.nixlore.dev>
In-Reply-To: <475100.rc2699760157@nixpkgs.nixlore.dev>
References: <475100@nixpkgs.nixlore.dev> <475100.rc2699760157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475100#discussion_r2700305613
X-GitHub-Login: rnhmjoj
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

It turns out systemd is not even a runtime dependency, only the pkg-config file is being used to get a bunch of file paths.
