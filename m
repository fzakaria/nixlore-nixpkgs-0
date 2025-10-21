From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxgw-bright: init at 5.527
Date: Tue, 21 Oct 2025 03:38:15 +0000
Message-ID: <453679.rc2446641913@nixpkgs.nixlore.dev>
In-Reply-To: <453679.rc2445529189@nixpkgs.nixlore.dev>
References: <453679@nixpkgs.nixlore.dev> <453679.rc2445529189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453679#discussion_r2446641913
X-GitHub-Login: ghost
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

No problem. But like some other fonts, the LXGW Bright repo itself already contains the font files. :)
