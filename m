From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/niri: add xwayland-satellite option
Date: Sat, 25 Oct 2025 13:17:27 +0000
Message-ID: <442948.rc2462788601@nixpkgs.nixlore.dev>
In-Reply-To: <442948.patch.71ba0309fafb@nixpkgs.nixlore.dev>
References: <442948@nixpkgs.nixlore.dev> <442948.patch.71ba0309fafb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442948#discussion_r2462788601
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/niri/xwayland-satellite.nix b/nixos/modules/programs/wayland/niri/xwayland-satellite.nix

I want to know why we are doing this in a separate file. This module is already very small, splitting it out seems like a waste.

This adds duplicate stuff (maintainers entry, the let binding for instance), which can be entirely omitted if we did this in one file.
