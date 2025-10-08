From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] windowtolayer: 0-unstable-2025-01-26 -> 0.3.1
Date: Wed, 08 Oct 2025 14:34:08 +0000
Message-ID: <449649.c3381849209@nixpkgs.nixlore.dev>
In-Reply-To: <449649@nixpkgs.nixlore.dev>
References: <449649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449649#issuecomment-3381849209
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's also limit `meta.platforms` to Linux and FreeBSD, like many other Wayland progs do: https://github.com/NixOS/nixpkgs/blob/20c4598c84a671783f741e02bf05cbfaf4907cff/pkgs/by-name/hy/hyprland/package.nix#L222 It's not supposed to be supported on Mac anyway
