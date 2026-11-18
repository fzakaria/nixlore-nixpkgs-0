From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-26.05] openssh: default withLdns to false
Date: Wed, 18 Nov 2026 20:14:08 +0000
Message-ID: <578329.c6990332691@nixpkgs.nixlore.dev>
In-Reply-To: <578329@nixpkgs.nixlore.dev>
References: <578329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578329#issuecomment-6990332691
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See my comment here: https://github.com/NixOS/nixpkgs/pull/571725#issuecomment-6985183249

I had sent Matrix messages to @SuperSandro2000, @mweinelt and @PhilipTaronQ about the possible security issue with the prior configuration - I don't think it warrants an advisory as VerifyHostKeyDNS= is not something configured by NixOS and ldns's shortcomings wrt `trust-ad` are known (or at least I made a public GitHub issue months ago with no response (https://github.com/NLnetLabs/ldns/issues/321)).
