From: "algernon" <algernon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] wolfssl: drop
Date: Sat, 28 Mar 2026 21:21:12 +0000
Message-ID: <504471.c4148835695@nixpkgs.nixlore.dev>
In-Reply-To: <504471@nixpkgs.nixlore.dev>
References: <504471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504471#issuecomment-4148835695
X-GitHub-Login: algernon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Right, I agree the licence shouldn’t be an issue in that case – but I rather wanted to check if you’d have an explicit objection to dropping the feature flag (e.g. perhaps because you consider GnuTLS support second‐class to wolfSSL in some way).

To be honest, if we're dropping feature flags, I'd drop wolfSSL, and perhaps build with GnuTLS by default too. GnuTLS is the primary library `riemann-c-client` was developed with, wolfSSL was added because I could. If you want to drop the feature flag, I have no objections, go ahead!

> (FWIW, git.madhouse-project.org seems to be down for me.)

Ooof... you might have gotten caught in my recent firewalling blast radius (I'm firewalling off entire /24 networks, because my VPS can't handle the ~4k req/sec scraper assault). If you can tell me your IP, I'll add it to the allow list. (I can be reached on matrix at `@algernoone:matrix.org`, or `algernon.42` on signal, or `firewall@gergo.csillger.hu` via e-mail [not subject to the firewall])
