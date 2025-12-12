From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenvBootstrapTools: fix build by fetching pie fix commit
Date: Fri, 12 Dec 2025 12:03:50 +0000
Message-ID: <448220.c3646211468@nixpkgs.nixlore.dev>
In-Reply-To: <448220@nixpkgs.nixlore.dev>
References: <448220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448220#issuecomment-3646211468
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uh, hold on, we never moved this patch to main gcc and removed it from bootstrap:
https://github.com/NixOS/nixpkgs/blob/9dabdba62a9ef450d065c7b3db97289040f9b1b4/pkgs/stdenv/linux/make-bootstrap-tools.nix#L50-L64

I currently do not have the capacity to get this fixed before saturday next week, but i suspect gcc 15 (which is now in staging) needs us to revisit this anyways quite soon.
