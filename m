From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.mkDerivation: let c2hs use GNU17 standard with gcc 15
Date: Sat, 14 Mar 2026 00:26:48 +0000
Message-ID: <498799.c4058911171@nixpkgs.nixlore.dev>
In-Reply-To: <498799@nixpkgs.nixlore.dev>
References: <498799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498799#issuecomment-4058911171
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In theory all packages except one should build after the next Stackage LTS bump since language-c 0.10.2 would be included. Then it would probably simpler to just add `--c2hs-option=-std=gnu17` manually for the remaining package that uses `[[nodiscard]]`.

We can of course also just merge this now and revert the change when the time comes which also sounds good to me.
