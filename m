From: "Curious-r" <Curious-r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dux-files: init at 2.0.0
Date: Sat, 24 Oct 2026 01:41:03 +0000
Message-ID: <576721.rc4365554639@nixpkgs.nixlore.dev>
In-Reply-To: <576721.patch.d9f4f852ec0c@nixpkgs.nixlore.dev>
References: <576721@nixpkgs.nixlore.dev> <576721.patch.d9f4f852ec0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576721#discussion_r4365554639
X-GitHub-Login: Curious-r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/dux-files/package.nix b/pkgs/by-name/du/dux-files/package.nix
> @@ -0,0 +1,108 @@
> [...]
> +  stdenv,
> +  bubblewrap,
> +  ffmpegthumbnailer,
> +  poppler-utils,
> +  quickshell,
> +}:
> +
> +buildGo127Module (finalAttrs: {

Could you add a comment explaining why `buildGo127Module` is preferred over `buildGoLatestModule` here, in line with the [[Go toolchain upgrade policy](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/go/README.md)](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/go/README.md)?
