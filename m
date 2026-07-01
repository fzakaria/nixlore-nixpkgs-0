From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tomodorange: init at 0.1.2
Date: Wed, 01 Jul 2026 16:33:10 +0000
Message-ID: <519743.rc3507599291@nixpkgs.nixlore.dev>
In-Reply-To: <519743.patch.f1a7ff8af859@nixpkgs.nixlore.dev>
References: <519743@nixpkgs.nixlore.dev> <519743.patch.f1a7ff8af859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519743#discussion_r3507599291
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tomodorange/package.nix b/pkgs/by-name/to/tomodorange/package.nix
> @@ -0,0 +1,26 @@
> +{ lib, rustPlatform, fetchFromGitHub, pkg-config, wayland, libcosmic }:

nixpkgs has no `libcosmic`. Probably you need `libcosmicAppHook`?

See https://nixos.org/manual/nixpkgs/unstable/#sec-language-cosmic
