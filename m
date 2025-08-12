From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ledger-live-desktop: NIXOS_OZONE_WL prevents app from properly starting
Date: Tue, 12 Aug 2025 19:10:58 +0000
Message-ID: <433150.c3180653829@nixpkgs.nixlore.dev>
In-Reply-To: <433150@nixpkgs.nixlore.dev>
References: <433150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433150#issuecomment-3180653829
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't replicate. Can you try removing `~/.config/Ledger Live/GPUCache/` (and also `~/.config/Ledger Live/DawnWebGPUCache/` if that doesn't fix it).
