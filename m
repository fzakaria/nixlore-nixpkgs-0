From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weston: 14.0.1 -> 15.0.0
Date: Sat, 21 Feb 2026 14:04:37 +0000
Message-ID: <492500.rc2836213660@nixpkgs.nixlore.dev>
In-Reply-To: <492500.patch.47f1a758a1b3@nixpkgs.nixlore.dev>
References: <492500@nixpkgs.nixlore.dev> <492500.patch.47f1a758a1b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492500#discussion_r2836213660
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/weston/package.nix b/pkgs/by-name/we/weston/package.nix
> @@ -49,24 +55,19 @@
> [...]
> -      url = "https://gitlab.freedesktop.org/wayland/weston/-/commit/b4386289d614f26e89e1c6eb17e048826e925ed1.patch";
> -      hash = "sha256-mkIOup44C9Kp42tFMXz8Sis4URmPi4t605MQG672nJU=";
> -    })
> -  ];
> -
>    depsBuildBuild = [ pkg-config ];
>    nativeBuildInputs = [
> +    glslang

Not conditional on vulkanSupport?
