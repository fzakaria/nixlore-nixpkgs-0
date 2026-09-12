From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.defcon: migrate to pyproject
Date: Sat, 12 Sep 2026 14:22:17 +0000
Message-ID: <560844.c5646460332@nixpkgs.nixlore.dev>
In-Reply-To: <560844@nixpkgs.nixlore.dev>
References: <560844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560844#issuecomment-5646460332
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would recommend merging this into staging since the rebuilds are pretty expensive (and I think rebuild a lot of nixos tests though I don't remember if this is still the case), so it unnecessarily slows down `*-unstable` channels for a refactor.
