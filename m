From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] driftwm: init at 0.21.0,nixos/driftwm: init
Date: Fri, 23 Oct 2026 05:53:40 +0000
Message-ID: <501860.rc4356570448@nixpkgs.nixlore.dev>
In-Reply-To: <501860.rc4353304373@nixpkgs.nixlore.dev>
References: <501860@nixpkgs.nixlore.dev> <501860.rc4353304373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501860#discussion_r4356570448
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/driftwm.nix b/nixos/tests/driftwm.nix

There are a few to compare with.  `nixos/tests/miracle-wm.nix` logs in through `common/auto.nix` and waits for the Wayland socket, which this test follows, and `sway.nix`, `dwl.nix` and `cage.nix` do the same kind of check.  This one checks that the session starts, that `wayland-info` can connect, and that X11 clients work through xwayland-satellite.
