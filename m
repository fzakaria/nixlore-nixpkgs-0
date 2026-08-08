From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sable-desktop: init at 1.21
Date: Sat, 08 Aug 2026 19:36:40 +0000
Message-ID: <548099.rc3741440170@nixpkgs.nixlore.dev>
In-Reply-To: <548099.rc3729630268@nixpkgs.nixlore.dev>
References: <548099@nixpkgs.nixlore.dev> <548099.rc3729630268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548099#discussion_r3741440170
X-GitHub-Login: ToasterUwU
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

Agreed, i second all of this.
