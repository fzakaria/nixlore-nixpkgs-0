From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib-networking: 2.90.0 -> 2.90.1
Date: Tue, 01 Dec 2026 04:34:57 +0000
Message-ID: <594405.r6125159608@nixpkgs.nixlore.dev>
In-Reply-To: <594405@nixpkgs.nixlore.dev>
References: <594405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594405#pullrequestreview-6125159608
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

read through the upstream commits and diff, all look relatively sane and low risk (and ≈half doesn't apply to us since we only use the default gnutls backend, not openssl). built `glib-networking` on x86_64-linux, aarch64-linux, and aarch64-darwin, and `glib-networking.tests` on {x86_64,aarch64}-linux. all looks fine.

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
