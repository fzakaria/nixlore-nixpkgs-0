From: "haylinmoore" <haylinmoore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kirimoto: init at 4.6.3
Date: Mon, 09 Mar 2026 21:54:02 +0000
Message-ID: <494042.rc2908137363@nixpkgs.nixlore.dev>
In-Reply-To: <494042.rc2906974743@nixpkgs.nixlore.dev>
References: <494042@nixpkgs.nixlore.dev> <494042.rc2906974743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494042#discussion_r2908137363
X-GitHub-Login: haylinmoore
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

Looking at other users of wrapType2, this PR seems to follow that those packages currently use.
