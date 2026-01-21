From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.exiv2: 0.17.5 -> 0.18.0
Date: Wed, 21 Jan 2026 18:25:57 +0000
Message-ID: <482094.c3780384500@nixpkgs.nixlore.dev>
In-Reply-To: <482094@nixpkgs.nixlore.dev>
References: <482094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482094#issuecomment-3780384500
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was advised against unstable in another PR [#480040 (comment)](https://github.com/NixOS/nixpkgs/pull/480040#issuecomment-3751099888)

Yeah, it has some disadvantages. Otherwise you could also try to fetch the commits that fix the tests as patches (using `fetchpatch`) if they have already been merged into `main` upstream.
