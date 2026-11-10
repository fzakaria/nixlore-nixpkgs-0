From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.anthropic: 1.8.0 -> 2.3.0
Date: Tue, 10 Nov 2026 00:35:56 +0000
Message-ID: <575786.c6755431613@nixpkgs.nixlore.dev>
In-Reply-To: <575786@nixpkgs.nixlore.dev>
References: <575786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575786#issuecomment-6755431613
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Main build errors are rust packages that need their system libs updated:
- `python3Packages.lancedb` @GaetanLepage mad the last change
- `python3Packages.arro3-io` #578849
- `python3Packages.nemo-relay` @SuperSandro2000 maintains

The rest:
- `music-assistant` #585822
- `python3Packages.mmcv`: C++ build failure



Note: Darwin needs `--option sandbox false`. Ugly, but it matches Hydra.
