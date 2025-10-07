From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustPlatform.buildRustPackage: miscelaneous modernization to unify `unpackPhase` and `cargoDeps.unpackPhase`
Date: Tue, 07 Oct 2025 00:04:03 +0000
Message-ID: <435278.r3307879662@nixpkgs.nixlore.dev>
In-Reply-To: <435278@nixpkgs.nixlore.dev>
References: <435278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435278#pullrequestreview-3307879662
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We no longer have to consider backporting to Nixpkgs 25.05.

I'll drop some overly conservative backport compatibility code.
