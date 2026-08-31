From: "singhc7" <singhc7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] girara: 2026.02.04 -> 2026.07.18
Date: Mon, 31 Aug 2026 06:28:32 +0000
Message-ID: <555841.rc3892186151@nixpkgs.nixlore.dev>
In-Reply-To: <555841.rc3867917797@nixpkgs.nixlore.dev>
References: <555841@nixpkgs.nixlore.dev> <555841.rc3867917797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555841#discussion_r3892186151
X-GitHub-Login: singhc7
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

Yes, I'm on aarch64-linux. I didn't try on x86_64-linux.
