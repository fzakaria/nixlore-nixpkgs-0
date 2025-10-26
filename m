From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/niri: add xwayland-satellite option
Date: Sun, 26 Oct 2025 05:02:27 +0000
Message-ID: <442948.rc2463197392@nixpkgs.nixlore.dev>
In-Reply-To: <442948.rc2462788601@nixpkgs.nixlore.dev>
References: <442948@nixpkgs.nixlore.dev> <442948.rc2462788601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442948#discussion_r2463197392
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/niri/xwayland-satellite.nix b/nixos/modules/programs/wayland/niri/xwayland-satellite.nix

While we do take extra care such that people can override our packages downstream (in accordance with our standards), we shouldn't structure our modules and packages to fulfil every downstream demand.

Please note that Nixpkgs tarball size increasing day by day, removing every bit of duplication helps, even a little bit.
