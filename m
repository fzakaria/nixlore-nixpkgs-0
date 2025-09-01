From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] util-linux: use `systemdLibs`, minor cleanup
Date: Mon, 01 Sep 2025 20:50:06 +0000
Message-ID: <439122.rc2314558611@nixpkgs.nixlore.dev>
In-Reply-To: <439122.rc2314500877@nixpkgs.nixlore.dev>
References: <439122@nixpkgs.nixlore.dev> <439122.rc2314500877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439122#discussion_r2314558611
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ut/util-linux/package.nix b/pkgs/by-name/ut/util-linux/package.nix
> @@ -21,6 +21,7 @@
>    pam,
>    systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemd,
>    systemd,

Yeah, I didn't want to change the interface too much. What would you recommend?
