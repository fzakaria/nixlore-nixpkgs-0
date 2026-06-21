From: "3j14" <3j14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitfourchette: init at 1.11.0
Date: Sun, 21 Jun 2026 19:36:53 +0000
Message-ID: <533880.rc3448960687@nixpkgs.nixlore.dev>
In-Reply-To: <533880.rc3448382054@nixpkgs.nixlore.dev>
References: <533880@nixpkgs.nixlore.dev> <533880.rc3448382054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533880#discussion_r3448960687
X-GitHub-Login: 3j14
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

Totally agree! I don't remember why I set it to false in the first place.
