From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] manager-io-server: init at 25.12.21.3153
Date: Fri, 26 Dec 2025 16:04:54 +0000
Message-ID: <474240.rc2648407426@nixpkgs.nixlore.dev>
In-Reply-To: <474240.patch.2b96639da925@nixpkgs.nixlore.dev>
References: <474240@nixpkgs.nixlore.dev> <474240.patch.2b96639da925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474240#discussion_r2648407426
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/manager-io-server/package.nix b/pkgs/by-name/ma/manager-io-server/package.nix
> @@ -0,0 +1,83 @@
> +{ lib
> +, stdenvNoCC

The CI failed because it checks that each file is formatted correctly (with nixfmt)
