From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] zig: replace generated dependencies with fixed-output derivations
Date: Mon, 08 Sep 2025 01:51:52 +0000
Message-ID: <438523.c3264313659@nixpkgs.nixlore.dev>
In-Reply-To: <438523@nixpkgs.nixlore.dev>
References: <438523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438523#issuecomment-3264313659
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does Zig offer strong guarantees about the bit‐for‐bit reproducibility of this fetcher output? I’m very hesitant to see more fetchers that call out to language package managers like this without very clear upstream commitments around output stability, because breaking FOD hashes is painful and can lead to silent errors. We have had to move to custom minimal fetcher implementations for Cargo, Node, and Yarn.
