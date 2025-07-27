From: "starius" <starius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sideswap: 1.8.0 -> 1.8.2
Date: Sun, 27 Jul 2025 18:00:21 +0000
Message-ID: <428783.c3124570413@nixpkgs.nixlore.dev>
In-Reply-To: <428783@nixpkgs.nixlore.dev>
References: <428783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428783#issuecomment-3124570413
X-GitHub-Login: starius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR doesn't update Rust library `libsideswap-client` which should be updated in sync with the main app.
See https://github.com/NixOS/nixpkgs/pull/421333

I'll try to make auto-update section to handle this automatically.
