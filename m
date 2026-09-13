From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] systemd: 261.3 -> 262
Date: Sun, 13 Sep 2026 11:03:04 +0000
Message-ID: <559244.r5190471445@nixpkgs.nixlore.dev>
In-Reply-To: <559244@nixpkgs.nixlore.dev>
References: <559244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559244#pullrequestreview-5190471445
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was just made aware of https://github.com/systemd/systemd/commit/6461c1b017b054a89970048d6f82b1fde76d8c71 / https://github.com/systemd/systemd/pull/42695.
We may want to move `libgcrypt` to `checkInputs`. When i have time i'll have to go through all our deps and see if they are still needed. This change mostly seems to affect checks and journal. Ty for @Letgamer for noticing and making me aware of it.
Yes, gcrypt already was optional, but afaict now it isn't needed at all for anything except checks and we should reflect that in our package recipe.
