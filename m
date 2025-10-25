From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/immich: reindex VectorChord indexes on update
Date: Sat, 25 Oct 2025 00:47:10 +0000
Message-ID: <455315.c3445387980@nixpkgs.nixlore.dev>
In-Reply-To: <455315@nixpkgs.nixlore.dev>
References: <455315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455315#issuecomment-3445387980
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've created a test: https://github.com/diogotcorreia/nixpkgs/commit/007307973c7183cc2d529b83b1a1e81e14b85ebe

Let me know if you want me to add it to this PR or to create another one (don't want to stall this fix too much).

One note about the test is that it only tests that the reindex is triggered, as I can't trigger the error you had without downgrading to a 0.4.x version which is much more complicated. This is because the version of the indexes (`10`) has been last changed on 0.5.0: https://github.com/tensorchord/VectorChord/blame/0.5.3/crates/vchordg/src/tuples.rs#L24
