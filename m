From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkProtonBinDerivation: re-apply wine.inf when the prefix version changes
Date: Tue, 03 Nov 2026 02:51:21 +0000
Message-ID: <581490.c6594205770@nixpkgs.nixlore.dev>
In-Reply-To: <581490@nixpkgs.nixlore.dev>
References: <581490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581490#issuecomment-6594205770
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is a good question, I would assume this applies to other proton distributions. If we confirm this, we could use the proposed [mkProtonBinDerivation](https://github.com/NixOS/nixpkgs/pull/580401) to handle it all in a single place.

Given all proton forks end up being down stream of proton-ge I would assume that it applies to everything. if thats the case, it definitely wouldnt hurt to apply this fix to the helper
