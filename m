From: "sophiebsw" <sophiebsw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] archon-lite: init at 9.3.85
Date: Mon, 22 Jun 2026 03:18:13 +0000
Message-ID: <534071.rc3449611718@nixpkgs.nixlore.dev>
In-Reply-To: <534071.rc3449471053@nixpkgs.nixlore.dev>
References: <534071@nixpkgs.nixlore.dev> <534071.rc3449471053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534071#discussion_r3449611718
X-GitHub-Login: sophiebsw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/archon-lite/package.nix b/pkgs/by-name/ar/archon-lite/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  lib,
> +  appimageTools,
> +  fetchurl,
> +  stdenvNoCC,
> +  nix-update-script,
> +}:
> +
> +# this is a workaround due to appimageTools.wrapType2 not passing strictDeps/__structuredAttrs

Also I am willing to make a PR for it myself if needed, I just don't want to get in anyone's way especially https://github.com/NixOS/nixpkgs/pull/498806.
