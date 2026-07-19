From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.cabal-add: update patch
Date: Sun, 19 Jul 2026 13:01:17 +0000
Message-ID: <543503.c5015812181@nixpkgs.nixlore.dev>
In-Reply-To: <543503@nixpkgs.nixlore.dev>
References: <543503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543503#issuecomment-5015812181
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch no longer applies on 0.2.1, and even after fixing that (https://github.com/Bodigrim/cabal-add/pull/12) HLS fails during configure due to inconsistency so I downgraded back
