From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] inkscape-extensions.inkstitch: 3.2.2 -> 3.3.0; python3Packages.pystitch: init at 1.0.1; python3Packages.pyembroidery: remove
Date: Sat, 29 Aug 2026 20:41:39 +0000
Message-ID: <547750.rc3887630256@nixpkgs.nixlore.dev>
In-Reply-To: <547750.patch.562b13e553e8@nixpkgs.nixlore.dev>
References: <547750@nixpkgs.nixlore.dev> <547750.patch.562b13e553e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547750#discussion_r3887630256
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/inkscape/extensions/inkstitch/default.nix b/pkgs/applications/graphics/inkscape/extensions/inkstitch/default.nix
> @@ -2,29 +2,25 @@
> [...]
>    python3,
>    fetchFromGitHub,
> -  fetchpatch,
>    gettext,
>  }:
>  let
> -  version = "3.2.2";
> +  version = "3.3.0";

For this we should also be able to use finalAttrs like in the previous commit.
