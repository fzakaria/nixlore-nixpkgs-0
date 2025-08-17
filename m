From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/btrfs: use sha256 instead of sha256_generic
Date: Sun, 17 Aug 2025 10:18:20 +0000
Message-ID: <434430.c3194288579@nixpkgs.nixlore.dev>
In-Reply-To: <434430@nixpkgs.nixlore.dev>
References: <434430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434430#issuecomment-3194288579
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to http://github.com/torvalds/linux/commit/e0cd3716910385ba1ccbd433c860516cf806fc71 `sha256-generic` is called `sha256-lib` now, because the completely generic version is no longer available and the module does the right thing, selecting arch specific code where available.

This "Should be baked into our kernel" still applies, but it could be `m` on some custom config kernels.
