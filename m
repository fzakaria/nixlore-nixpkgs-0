From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/niri: add xwayland-satellite option
Date: Sat, 25 Oct 2025 14:07:50 +0000
Message-ID: <442948.rc2462829577@nixpkgs.nixlore.dev>
In-Reply-To: <442948.rc2462788601@nixpkgs.nixlore.dev>
References: <442948@nixpkgs.nixlore.dev> <442948.rc2462788601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442948#discussion_r2462829577
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/niri/xwayland-satellite.nix b/nixos/modules/programs/wayland/niri/xwayland-satellite.nix

It was originally in one file, but Sodiboo [suggested splitting it into multiple small modules](https://github.com/NixOS/nixpkgs/pull/442948#pullrequestreview-3226735502) so that it is easier for his Niri flake to work around this.
