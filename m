From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.{pyimg4,smart-meter-texas}: fix against asn1 3.x by adding asn1_2
Date: Mon, 24 Aug 2026 13:31:23 +0000
Message-ID: <555937.r5008349724@nixpkgs.nixlore.dev>
In-Reply-To: <555937@nixpkgs.nixlore.dev>
References: <555937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555937#pullrequestreview-5008349724
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Versioned attributes are not allowed in `dependencies` (they must not be propagated by `python3Packages`). You can downgrade asn1 instead.
