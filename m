From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.botan-bindings: Fix broken package AND haskellPackages.botan-low: Skip failing tests
Date: Tue, 12 Aug 2025 09:14:59 +0000
Message-ID: <430146.c3178468050@nixpkgs.nixlore.dev>
In-Reply-To: <430146@nixpkgs.nixlore.dev>
References: <430146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430146#issuecomment-3178468050
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To enable the build of botan-low you need to run `./maintainers/scripts/haskell/regenerate-hackage-packages.sh` without the fast. (To update the list of transitively broken packages.)

That list of disabled tests is quite long. While I understand your desire to be thorough here I am curious whether you have an understanding why exactly those tests are broken and whether that is fine. If not, simply always disabling the broken tests is probably not better than disabling all tests, is it?
