From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcbor: 0.14.0 -> 0.14.1
Date: Sun, 15 Nov 2026 18:17:29 +0000
Message-ID: <588335.r5912139840@nixpkgs.nixlore.dev>
In-Reply-To: <588335@nixpkgs.nixlore.dev>
References: <588335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588335#pullrequestreview-5912139840
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

fixes GHSA-frh9-3gqx-pqg2 and GHSA-pj89-8hch-p7vp.

diff is small and looks fine, builds on all three major platforms. also built `libcbor.tests` on x86_64-linux.

0.15.0 looks much bigger, more breaking, ~~and more claude~~, so let's _not_ get that one in before branch off.

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
