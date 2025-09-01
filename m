From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] util-linux: use `systemdLibs`, minor cleanup
Date: Mon, 01 Sep 2025 19:31:45 +0000
Message-ID: <439122.rc2314500877@nixpkgs.nixlore.dev>
In-Reply-To: <439122.patch.6fdf69579f43@nixpkgs.nixlore.dev>
References: <439122@nixpkgs.nixlore.dev> <439122.patch.6fdf69579f43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439122#discussion_r2314500877
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ut/util-linux/package.nix b/pkgs/by-name/ut/util-linux/package.nix
> @@ -21,6 +21,7 @@
>    pam,
>    systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemd,
>    systemd,

Is this still necessary? Can we use systemdLibs above?
