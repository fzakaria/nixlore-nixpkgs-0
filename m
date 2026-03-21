From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildLakePackage, leanPackages: init
Date: Sat, 21 Mar 2026 20:38:10 +0000
Message-ID: <497946.r3986775860@nixpkgs.nixlore.dev>
In-Reply-To: <497946@nixpkgs.nixlore.dev>
References: <497946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497946#pullrequestreview-3986775860
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks mostly good, high-quality. Thanks for this (I'd still appreciate a look from vbgl, I'm a bit cranky in the Lean ecosystem). Few remarks:

- Can you provide a manual piece (not blocking for this PR) to explain how to use this fetcher ecosystem, what are the expectations, etc. ?

Out of curiosity, do you plan of providing fine-grained derivation for Lean builds and Lake dependency fetching? For Lean builds, in the past, Lean 4 shipped with a native Nix understanding and had unit of compilation-grained build support, this was pretty cool (though maintenance was non trivial I heard). For Lake dependency fetching, I wonder if it would make sense to look at what cargo/Rust did recently.

Reviewed-by: RaitoBezarius <RaitoBezarius@users.noreply.github.com>
