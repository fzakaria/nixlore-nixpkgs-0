From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] haskellPackages.haskell-language-server: fix or bump deps
Date: Sat, 30 May 2026 10:18:52 +0000
Message-ID: <525752.r4395129104@nixpkgs.nixlore.dev>
In-Reply-To: <525752@nixpkgs.nixlore.dev>
References: <525752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525752#pullrequestreview-4395129104
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the manual updates are a bit of a smell. It'd be better to ignore them in the stackage update script if we want to jump ahead of nightly and add our own bounds if need be. This is not such a bad idea as HLS is not tracked by nightly and our primary target here anyways. cc @maralorn
