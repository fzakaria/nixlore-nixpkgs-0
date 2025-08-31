From: "mikatammi" <mikatammi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.botan-bindings: Fix broken package AND haskellPackages.botan-low: Skip failing tests
Date: Sun, 31 Aug 2025 00:57:35 +0000
Message-ID: <430146.c3239641281@nixpkgs.nixlore.dev>
In-Reply-To: <430146@nixpkgs.nixlore.dev>
References: <430146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430146#issuecomment-3239641281
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some of them are simply unfinished testcases, and for some I already created PRs in the upstream repo (https://github.com/haskell-cryptography/botan/pull/22 https://github.com/haskell-cryptography/botan/pull/23), but in my investigations I think some of the failures also come from the Botan C++-library itself
