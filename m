From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.wtforms: 3.2.1 -> 3.3.2
Date: Wed, 09 Dec 2026 14:21:32 +0000
Message-ID: <578423.c7554072809@nixpkgs.nixlore.dev>
In-Reply-To: <578423@nixpkgs.nixlore.dev>
References: <578423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578423#issuecomment-7554072809
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209142132.yjqXRu8xfR-sxGb_qtpPZlAXccp_eJ0Df7oFKMUpgC0@z>

I removed the `3_2` version, since it is only used by one derivation.  `beanhub-cli` and `irrd` fail on hydra since 2026-06-26 (https://hydra.nixos.org/build/332926281 and https://hydra.nixos.org/build/332991305). The rest should be fixed
