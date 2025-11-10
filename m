From: "TheSunCat" <TheSunCat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.plasma-bigscreen: init at unstable-2025-07-25
Date: Mon, 10 Nov 2025 00:00:05 +0000
Message-ID: <428353.c3508970343@nixpkgs.nixlore.dev>
In-Reply-To: <428353@nixpkgs.nixlore.dev>
References: <428353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428353#issuecomment-3508970343
X-GitHub-Login: TheSunCat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice! Thanks for sharing :)
This indeed gets it running for me, when launched via SDDM.
~~Unfortunately Bigscreen performance in a NixOS VM is abysmal, so it was difficult to test further than the UI booting.~~ Nevermind, had to enable GPU accel for the VM. Works great!
https://github.com/user-attachments/assets/90730c46-e476-4bdd-a1e4-17282d2b236c

See [here](https://git.allpurposem.at/mat/bigscreen-waydroid-vm/src/commit/d5a30a4cc69065a84c4ae16b59b54d8b06174347/configuration.nix) for a working VM.
