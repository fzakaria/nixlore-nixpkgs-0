From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dingtalk: init linux at 8.1.0.6021101 and darwin at 8.2.10
Date: Tue, 30 Sep 2025 23:02:44 +0000
Message-ID: <431371.rc2393017684@nixpkgs.nixlore.dev>
In-Reply-To: <431371.rc2366112070@nixpkgs.nixlore.dev>
References: <431371@nixpkgs.nixlore.dev> <431371.rc2366112070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431371#discussion_r2393017684
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/dingtalk/package.nix b/pkgs/by-name/di/dingtalk/package.nix
> @@ -0,0 +1,237 @@
> [...]
> +    autoPatchelfHook
> +    makeWrapper
> +    qt5.wrapQtAppsHook
> +    copyDesktopItems
> +    dpkg
> +  ];
> +
> +  buildInputs = libraries;

What I want to say is that buildInputs may only need part of the libraries
