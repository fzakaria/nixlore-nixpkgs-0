From: "Chaostheorie" <Chaostheorie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] harfbuzz: 13.2.1 -> 14.5.0
Date: Fri, 11 Sep 2026 01:16:31 +0000
Message-ID: <524641.c5627908800@nixpkgs.nixlore.dev>
In-Reply-To: <524641@nixpkgs.nixlore.dev>
References: <524641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524641#issuecomment-5627908800
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is needed to build with llvm23: [harfbuzz/harfbuzz#6059](https://github.com/harfbuzz/harfbuzz/issues/6059)

I believe the maintainer of harfbuzz, behdad, responded in the comments that 14.3.0 would have this included.

I can test later if any extra changes are required although I don't believe this would be relevant for the nixpkgs package. Based on my understanding of the default stdenv, Harfbuzz is built with GCC.

This PR is also waiting for a full review for months. Any extra changes that would make the review harder should probably be done in another PR.
