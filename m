From: "colepearson27" <colepearson27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pathplanner: init at 2026.1.2
Date: Fri, 22 May 2026 05:09:17 +0000
Message-ID: <499329.rc3285957059@nixpkgs.nixlore.dev>
In-Reply-To: <499329.rc3284944719@nixpkgs.nixlore.dev>
References: <499329@nixpkgs.nixlore.dev> <499329.rc3284944719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499329#discussion_r3285957059
X-GitHub-Login: colepearson27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pathplanner/package.nix b/pkgs/by-name/pa/pathplanner/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  fetchFromGitHub,
> +  flutter,
> +}:
> +
> +flutter.buildFlutterApplication rec {
> +  pname = "pathplanner";
> +  version = "2026.1.2";
> +

Setting __structuredAttrs causes the build to fail with this error "ln: failed to create symbolic link 'pubspec.lock' -> '': No such file or directory." Is there a specific reason you thing it should be used. I am not familiar with what is does.
