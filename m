From: "chrisheib" <chrisheib@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nvidia: `nova_core` can cause boot loop
Date: Tue, 23 Dec 2025 20:16:53 +0000
Message-ID: <473350.c3687867564@nixpkgs.nixlore.dev>
In-Reply-To: <473350@nixpkgs.nixlore.dev>
References: <473350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/473350#issuecomment-3687867564
X-GitHub-Login: chrisheib
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ... and I just deleted old generations before the switch

Obligatory advice to add `nix-env --delete-generations +5 && nix-collect-garbage` to your rebuild alias to keep the disk clean while keeping a few generations around as fallback. (Or use the garbage collect from nh, that works great too.)
