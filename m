From: "chemonke" <chemonke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.biopandas: fix numpy 2.4 compatibility
Date: Sun, 31 May 2026 05:56:31 +0000
Message-ID: <521225.c4585868369@nixpkgs.nixlore.dev>
In-Reply-To: <521225@nixpkgs.nixlore.dev>
References: <521225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521225#issuecomment-4585868369
X-GitHub-Login: chemonke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverted  to replaceFail because the patch I submitted to upstream now evolved to having additional fixes for biopandas 3.0 (which hasn't hit nixpkgs yet), see https://github.com/BioPandas/biopandas/pull/157. That's also why you got the hash mismatch @phibkro (I think?)
