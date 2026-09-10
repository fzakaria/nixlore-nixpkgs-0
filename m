From: "novalkun" <novalkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordvpn: 5.3.0 -> 5.4.0
Date: Thu, 10 Sep 2026 15:38:20 +0000
Message-ID: <561230.c5621321289@nixpkgs.nixlore.dev>
In-Reply-To: <561230@nixpkgs.nixlore.dev>
References: <561230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561230#issuecomment-5621321289
X-GitHub-Login: novalkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NIXPKGS_ALLOW_UNFREE=1 nixos-rebuild build-vm \
  -I nixpkgs=. \
  -I nixos-config=/tmp/nordvpn-vm.nix
./result/bin/run-nixos-vm
