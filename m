From: "schembriaiden" <schembriaiden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dux-files: init at 2.0.0
Date: Sat, 24 Oct 2026 09:48:15 +0000
Message-ID: <576721.rc4366754036@nixpkgs.nixlore.dev>
In-Reply-To: <576721.rc4365554639@nixpkgs.nixlore.dev>
References: <576721@nixpkgs.nixlore.dev> <576721.rc4365554639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576721#discussion_r4366754036
X-GitHub-Login: schembriaiden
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

Thanks for linking the Go upgrade policy, I will switch to latest. I just kept it at Go 1.27 because dux-files uses that, but since they say that everything is backwards compatible then it shouldn't be a problem.
