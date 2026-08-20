From: "TyceHerrman" <TyceHerrman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.py-key-value-aio: 0.3.0 -> 0.4.5
Date: Thu, 20 Aug 2026 21:14:34 +0000
Message-ID: <553746.c5361744505@nixpkgs.nixlore.dev>
In-Reply-To: <553746@nixpkgs.nixlore.dev>
References: <553746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553746#issuecomment-5361744505
X-GitHub-Login: TyceHerrman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The aarch64-linux CI failure is music-assistant 2.9.13 initializes the complete Smart Fades model for test_digital_silence_yields_finite_spectral_centroid and fails while initializing QNNPACK. its Nix recipe already excludes other aarch64-linux tests with the same QNNPACK limitation. 

Upstream isolated the test fixture in [music-assistant/server#4975](https://github.com/music-assistant/server/pull/4975), and that change is included in [2.10.0rc3](https://github.com/music-assistant/server/releases/tag/2.10.0rc3). will be fixed once stable 2.10.0 is released and pkg is bumped
