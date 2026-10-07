From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor: 0.4.9.13 -> 0.4.9.14
Date: Wed, 07 Oct 2026 17:22:01 +0000
Message-ID: <571384.r5445852565@nixpkgs.nixlore.dev>
In-Reply-To: <571384@nixpkgs.nixlore.dev>
References: <571384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571384#pullrequestreview-5445852565
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

changelog: https://gitlab.torproject.org/tpo/core/tor/-/raw/tor-0.4.9.14/ReleaseNotes
diff: https://gitlab.torproject.org/tpo/core/tor/-/compare/tor-0.4.9.13...tor-0.4.9.14

tested, on a mix of {x86_64,aarch64}-linux:
- running a relay with the NixOS module
- usage as a SOCKS5 proxy with curl
- usage as a standalone instance with Tor Browser
- running a full mini-network in the NixOS test

everything looks good. thanks cve :3

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
