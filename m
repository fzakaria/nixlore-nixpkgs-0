From: "lunar-seal" <lunar-seal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sable-desktop: init at 1.21
Date: Wed, 12 Aug 2026 19:18:29 +0000
Message-ID: <548099.rc3769604827@nixpkgs.nixlore.dev>
In-Reply-To: <548099.rc3729630268@nixpkgs.nixlore.dev>
References: <548099@nixpkgs.nixlore.dev> <548099.rc3729630268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548099#discussion_r3769604827
X-GitHub-Login: lunar-seal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/sable-desktop/package.nix b/pkgs/by-name/sa/sable-desktop/package.nix
> @@ -0,0 +1,176 @@
> [...]
> +  xdg-utils,
> +  libayatana-appindicator,
> +  wrapGAppsHook3,
> +  stdenv,
> +}:
> +
> +let
> +  isCef = !stdenv.hostPlatform.isDarwin;

I agree with all of this. I added runtime as an argument and will add wry support again, as that should work now on linux.
