From: "TheMuso" <TheMuso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bitcoind-knots Version: 29.2.knots20251010: Failed to start bitcoind.service
Date: Tue, 28 Oct 2025 19:32:53 +0000
Message-ID: <455675.c3458165524@nixpkgs.nixlore.dev>
In-Reply-To: <455675@nixpkgs.nixlore.dev>
References: <455675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455675#issuecomment-3458165524
X-GitHub-Login: TheMuso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ended up creating an overlay for bitcoin-knots and included libsodium as a build input which works for me.
