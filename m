From: "MithicSpirit" <MithicSpirit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] girara: 2026.02.04 -> 2026.07.18
Date: Thu, 27 Aug 2026 01:04:59 +0000
Message-ID: <555841.rc3867917797@nixpkgs.nixlore.dev>
In-Reply-To: <555841.patch.b136bf6c5a45@nixpkgs.nixlore.dev>
References: <555841@nixpkgs.nixlore.dev> <555841.patch.b136bf6c5a45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555841#discussion_r3867917797
X-GitHub-Login: MithicSpirit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/girara/package.nix b/pkgs/by-name/gi/girara/package.nix
> @@ -59,13 +59,11 @@ stdenv.mkDerivation (finalAttrs: {
>      xvfb-run
>    ];
>  
> -  doCheck = !stdenv.hostPlatform.isDarwin;
> +  # Tests fail in the Nix sandbox due to dbus-daemon initialization issues

Tests succeed on my machine. Maybe it depends on architecture? I'm on x86_64-linux, and it looks like you're on aarch64-linux.
