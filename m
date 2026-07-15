From: "srd424" <srd424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] vivaldi: 8.0.4033.54 -> 8.1.4087.48
Date: Wed, 15 Jul 2026 15:38:46 +0000
Message-ID: <540876.c4982450795@nixpkgs.nixlore.dev>
In-Reply-To: <540876@nixpkgs.nixlore.dev>
References: <540876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540876#issuecomment-4982450795
X-GitHub-Login: srd424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before I open a proper bug for this, is this working for everyone else? Running via home-manager on Ubuntu 26.04 I'm seeing:
`/nix/store/2vybfvn4qc18v5mhlr9k07nd4n31m16j-vivaldi-8.1.4087.48/bin/.vivaldi-wrapped: symbol lookup error: /nix/store/2vybfvn4qc18v5mhlr9k07nd4n31m16j-vivaldi-8.1.4087.48/bin/.vivaldi-wrapped: undefined symbol: av_dynamic_hdr_smpte2094_app5_to_t35`
