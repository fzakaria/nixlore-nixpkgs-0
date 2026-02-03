From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] owocr: 1.7.5-unstable-2024-06-26 -> 1.26.3
Date: Tue, 03 Feb 2026 22:41:38 +0000
Message-ID: <481819.rc2761314267@nixpkgs.nixlore.dev>
In-Reply-To: <481819.patch.4aa394558334@nixpkgs.nixlore.dev>
References: <481819@nixpkgs.nixlore.dev> <481819.patch.4aa394558334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481819#discussion_r2761314267
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ow/owocr/package.nix b/pkgs/by-name/ow/owocr/package.nix
> @@ -3,17 +3,28 @@
>    python3Packages,
>    fetchFromGitHub,
>  }:
> +let
> +  pyinputfix = python3Packages.pynput.overrideAttrs {

Maybe put a comment on why you did this and a link of the fork as well ?
