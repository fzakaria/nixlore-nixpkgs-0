From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkProtonBinDerivation: re-apply wine.inf when the prefix version changes
Date: Mon, 02 Nov 2026 22:20:37 +0000
Message-ID: <581490.c6589930693@nixpkgs.nixlore.dev>
In-Reply-To: <581490@nixpkgs.nixlore.dev>
References: <581490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581490#issuecomment-6589930693
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am wondering how the other wine distributions in nixpkgs are handling that, as the issue does not sound very proton-ge specific to me. Does it maybe make sense to solve it for all of them the same way with some common function? And if there is already a solution for others, we might want to use that here if feasible.

This is a good question, I would assume this applies to other proton distributions. If we confirm this, we could use the proposed [mkProtonBinDerivation](https://github.com/NixOS/nixpkgs/pull/580401) to handle it all in a single place.
