From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cabal-gild: add top-level attribute, add tfausak as maintainer
Date: Thu, 12 Nov 2026 17:21:07 +0000
Message-ID: <579257.c6830758497@nixpkgs.nixlore.dev>
In-Reply-To: <579257@nixpkgs.nixlore.dev>
References: <579257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579257#issuecomment-6830758497
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This solution is strictly worse since using `overrideAttrs` makes later `overrideCabal` revert those changes which can be problematic.
