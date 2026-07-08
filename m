From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] simplenote: init at version 2.27.1
Date: Wed, 08 Jul 2026 17:04:28 +0000
Message-ID: <487039.rc3545872950@nixpkgs.nixlore.dev>
In-Reply-To: <487039.patch.a47007f6b29f@nixpkgs.nixlore.dev>
References: <487039@nixpkgs.nixlore.dev> <487039.patch.a47007f6b29f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487039#discussion_r3545872950
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/simplenote/package.nix b/pkgs/by-name/si/simplenote/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +  fetchurl,
> +  nix-update-script,
> +  makeDesktopItem,
> +}:
> +
> +let
> +  pname = "simplenote";
> +  version = "2.24.0";

The latest version is 2.27.1.

Other than that the PR LGTM
