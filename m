From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ubootRaspberryPiAarch64: init
Date: Wed, 25 Feb 2026 10:59:52 +0000
Message-ID: <493816.c3958458915@nixpkgs.nixlore.dev>
In-Reply-To: <493816@nixpkgs.nixlore.dev>
References: <493816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493816#issuecomment-3958458915
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we should packaging more SBC hardware specific uboot (or kernel), instead, to package it in nixos-hardware and get it cached from hydra.

Furthermore, we should gradually phase out the Raspberry Pi u-boot already included in nixpkgs.
