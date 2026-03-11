From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.mkDerivation: let c2hs use GNU17 standard with gcc 15
Date: Wed, 11 Mar 2026 11:46:51 +0000
Message-ID: <498799.c4038667364@nixpkgs.nixlore.dev>
In-Reply-To: <498799@nixpkgs.nixlore.dev>
References: <498799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498799#issuecomment-4038667364
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should be merged at the end of the cycle/to staging since it causes a set rebuild.

Tested packages using c2hs and microlens which doesn't. Also GHC bootstraps fine ofc.
