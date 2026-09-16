From: "LuckShiba" <LuckShiba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dms-shell: remove optional dependency options
Date: Wed, 16 Sep 2026 14:55:43 +0000
Message-ID: <563323.c5699555643@nixpkgs.nixlore.dev>
In-Reply-To: <563323@nixpkgs.nixlore.dev>
References: <563323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563323#issuecomment-5699555643
X-GitHub-Login: LuckShiba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Which of the current external dependencies do you think should be part of the default DMS package set?

At least `matugen` and `cava`... and `glib` if it's really a necessity for VPN, but NetworkManager should be removed. 

I think it may also be worth removing the `services.power-profiles-daemon.enable = lib.mkDefault true;`, it's an opinionated choice given there's also TLP and tuned with support for PPD interfaces...
