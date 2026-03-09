From: "dtvillafana" <dtvillafana@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kirimoto: init at 4.6.3
Date: Mon, 09 Mar 2026 17:41:20 +0000
Message-ID: <494042.rc2906974743@nixpkgs.nixlore.dev>
In-Reply-To: <494042.patch.07c75570f2b8@nixpkgs.nixlore.dev>
References: <494042@nixpkgs.nixlore.dev> <494042.patch.07c75570f2b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494042#discussion_r2906974743
X-GitHub-Login: dtvillafana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kirimoto/package.nix b/pkgs/by-name/ki/kirimoto/package.nix
> @@ -0,0 +1,42 @@
> +{
> +  lib,
> +  appimageTools,
> +  fetchurl,
> +}:
> +
> +let
> +  version = "4.6.3";

I think version, pname, and src should be moved under appimageTools.wrapType2.

Use finalAttrs like it is [here](https://github.com/NixOS/nixpkgs/pull/491443/changes#diff-ad3e8742098d0cb5738683c9802a6b95f752c1172c1e1f2ce86e9599eb289599R19) for the version in the URL.
