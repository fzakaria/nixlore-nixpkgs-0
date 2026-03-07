From: "waltmck" <waltmck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: trezord: systemd unit crashes when device is not plugged in
Date: Sat, 07 Mar 2026 06:28:53 +0000
Message-ID: <434125.c4015726237@nixpkgs.nixlore.dev>
In-Reply-To: <434125@nixpkgs.nixlore.dev>
References: <434125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/434125#issuecomment-4015726237
X-GitHub-Login: waltmck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mitchmindtree It probably could be upstreamed, similar logic is in [another module](https://github.com/NixOS/nixpkgs/blob/80bdc1e5ce51f56b19791b52b2901187931f5353/nixos/modules/hardware/logitech.nix#L88). The only issue is that we would have to make sure we get device ID's from all Trezor device models (and add new ones as new devices are released).

Alternatively, maybe we could just filter by vendor ID? That should probably work, assuming all Trezor devices share the same vendor ID (which they should in theory).
