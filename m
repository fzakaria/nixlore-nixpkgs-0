From: "jasonxue1" <jasonxue1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxgw-bright: init at 5.527
Date: Mon, 20 Oct 2025 16:29:50 +0000
Message-ID: <453679.rc2445529189@nixpkgs.nixlore.dev>
In-Reply-To: <453679.patch.c75968247547@nixpkgs.nixlore.dev>
References: <453679@nixpkgs.nixlore.dev> <453679.patch.c75968247547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453679#discussion_r2445529189
X-GitHub-Login: jasonxue1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lx/lxgw-bright/package.nix b/pkgs/by-name/lx/lxgw-bright/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +stdenvNoCC.mkDerivation rec {
> +  pname = "lxgw-bright";
> +  version = "5.527";
> +
> +  src = fetchurl {
> +    url = "https://github.com/lxgw/LxgwBright/releases/download/v${version}/LXGWBright.7z";
> +    hash = "sha256-COBFjC44uiAUz/DSUnaB/laQlq4QK8g399HLiHnzTO0=";
> +  };

It's better to build from source instead of downloading prebuilt binary.
