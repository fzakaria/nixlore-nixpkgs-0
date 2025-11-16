From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] drawy: init at 1.0.0-alpha-unstable-2025-11-16
Date: Sun, 16 Nov 2025 21:52:04 +0000
Message-ID: <462071.rc2532265644@nixpkgs.nixlore.dev>
In-Reply-To: <462071.rc2531293435@nixpkgs.nixlore.dev>
References: <462071@nixpkgs.nixlore.dev> <462071.rc2531293435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462071#discussion_r2532265644
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/drawy/package.nix b/pkgs/by-name/dr/drawy/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +    qt6.wrapQtAppsHook
> +  ];
> +
> +  buildInputs = with qt6; [
> +    qtbase
> +    qttools
> +  ];
> +

Looks like the tagged `1.0.0-alpha` doesn't have the icons in the repo yet, should we wait or should I pin the latest rev instead?
