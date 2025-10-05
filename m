From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] music-assistant: build librespot fork
Date: Sun, 05 Oct 2025 18:10:37 +0000
Message-ID: <447147.rc2404599505@nixpkgs.nixlore.dev>
In-Reply-To: <447147.patch.21bd89d4052d@nixpkgs.nixlore.dev>
References: <447147@nixpkgs.nixlore.dev> <447147.patch.21bd89d4052d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447147#discussion_r2404599505
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/librespot-ma/package.nix b/pkgs/by-name/li/librespot-ma/package.nix

I am of the opinion that this should be moved to `pkgs/by-name/li/librespot-ma/package.nix`.

You are then able to simply update the `librespot` reference `nixos/modules/services/audio/music-assistant.nix` to `librespot-ma`.
Doing so would also improve the effectiveness of our nixpkgs tooling and would allow you to use e.g. https://github.com/NixOS/nixpkgs-merge-bot as maintainer of said package.
