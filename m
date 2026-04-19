From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] durdraw: init at 0.29.0
Date: Sun, 19 Apr 2026 01:36:28 +0000
Message-ID: <501816.rc3106132204@nixpkgs.nixlore.dev>
In-Reply-To: <501816.patch.c7dfd8291c6e@nixpkgs.nixlore.dev>
References: <501816@nixpkgs.nixlore.dev> <501816.patch.c7dfd8291c6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501816#discussion_r3106132204
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/durdraw/package.nix b/pkgs/by-name/du/durdraw/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  };
> +
> +  build-system = with python3Packages; [
> +    setuptools
> +  ];
> +
> +  dependencies = with python3Packages; [
> +    pillow

pillow is an optional dependency for durdraw.

See for eg. one way to incorporate this https://github.com/msyds/sydpkgs/blob/main/pkgs/durdraw/default.nix
