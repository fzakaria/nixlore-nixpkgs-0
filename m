From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linkding: init at v1.45.0
Date: Wed, 15 Apr 2026 17:25:57 +0000
Message-ID: <509346.rc3088225076@nixpkgs.nixlore.dev>
In-Reply-To: <509346.patch.5c55071c5b8e@nixpkgs.nixlore.dev>
References: <509346@nixpkgs.nixlore.dev> <509346.patch.5c55071c5b8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509346#discussion_r3088225076
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/web-apps/linkding.nix b/nixos/tests/web-apps/linkding.nix
> @@ -0,0 +1,38 @@
> +{ lib, pkgs, ... }:

Since you mentioned the postgres configuration is more complex, maybe it should have a similar set of tests? At the very least, ensuring everything gets set up properly would be good.
