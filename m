From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitfourchette: init at 1.11.0
Date: Sun, 21 Jun 2026 12:09:59 +0000
Message-ID: <533880.rc3448382054@nixpkgs.nixlore.dev>
In-Reply-To: <533880.patch.0b63acf0db65@nixpkgs.nixlore.dev>
References: <533880@nixpkgs.nixlore.dev> <533880.patch.0b63acf0db65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533880#discussion_r3448382054
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitfourchette/package.nix b/pkgs/by-name/gi/gitfourchette/package.nix
> @@ -0,0 +1,101 @@
> [...]
> +  git,
> +  qt6,
> +  imagemagick,
> +  cacert,
> +  hicolor-icon-theme,
> +  nix-update-script,
> +  withPygments ? true,
> +  withMfusepy ? false,

I think this should be both `true` by default since upstream AppImage include both features.

https://github.com/jorio/gitfourchette/blob/f641beb75c9987f599c03466abce3f901a94501f/pkg/appimage/build-appimage.sh#L26
