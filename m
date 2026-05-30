From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hermes-wireshare: a gnutella/torrent servent and edonkey client in java - version 7.0
Date: Sat, 30 May 2026 19:32:04 +0000
Message-ID: <525871.r4395841315@nixpkgs.nixlore.dev>
In-Reply-To: <525871@nixpkgs.nixlore.dev>
References: <525871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525871#pullrequestreview-4395841315
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

See my comment above

Also, the package seems to be added without a maintainer. I don't remember what the exact policy on accepting new packages in `nixpkgs` is at the moment, but I doubt maintainerless packages are accepted. You will either have to add yourself as a maintainer (the contributing docs do describe the procedure, I believe), or not add this to nixpkgs and instead provide a nix build recipe in the package's upstream.
