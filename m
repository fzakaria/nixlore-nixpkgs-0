From: "cpu" <cpu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Inventory of Crypto libraries
Date: Sun, 06 Dec 2026 16:41:25 +0000
Message-ID: <598096.c7460945493@nixpkgs.nixlore.dev>
In-Reply-To: <598096@nixpkgs.nixlore.dev>
References: <598096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/598096#issuecomment-7460945493
X-GitHub-Login: cpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How does wireguard deal with PQ?

See ["Post Quantum WireGuard, WireGuard v2, ongoing AI discoveries, and so forth"](https://lists.zx2c4.com/pipermail/wireguard/2026-December/009817.html). TLDR: PQ today iff you can distribute a symmetric pre-shared key securely. More coming later.

> To my understanding, tailscale is/was working on PQC compat

Indeed, more detail here; https://tailscale.com/docs/concepts/post-quantum-cryptography

> If the security updates happen and are reasonably quick and make sense, i won't immediately object, but i will always be reserved.

👍 A sound policy. I think we should dissuade use of `*ring*` most specifically because of the general maintenance status & the absence of PQ algorithms. That's the driving force behind deprecating it in rustls 0.23.48 and removing it as a first-party provider for 0.24.
