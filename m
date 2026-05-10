From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sm64coopdx: Switch back to using `tag` instead of `rev` when fetching `src`
Date: Sun, 10 May 2026 10:16:26 +0000
Message-ID: <518516.c4415036804@nixpkgs.nixlore.dev>
In-Reply-To: <518516@nixpkgs.nixlore.dev>
References: <518516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518516#issuecomment-4415036804
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I verified by deleting the `hash =` line and then trying to build; it reports the same hash.

Here’s a tip: you can also verify that the hash is correct by running `nix-build --check -A sm64coopdx.src`. I find that method to be slightly easier because you don’t have to bother editing the `package.nix` file.
