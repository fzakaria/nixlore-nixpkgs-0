From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] hyprmod: init at 0.4.0
Date: Fri, 08 May 2026 13:43:36 +0000
Message-ID: <505419.rc3209050133@nixpkgs.nixlore.dev>
In-Reply-To: <505419.patch.b77dd94a1c6e@nixpkgs.nixlore.dev>
References: <505419@nixpkgs.nixlore.dev> <505419.patch.b77dd94a1c6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505419#discussion_r3209050133
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hyprland-config/default.nix b/pkgs/development/python-modules/hyprland-config/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  lib,
> +  buildPythonPackage,
> +  fetchFromGitHub,
> +  hatchling,
> +  pytestCheckHook,
> +}:
> +
> +buildPythonPackage rec {

Use finalAttrs instead of rec here and everywhere else
