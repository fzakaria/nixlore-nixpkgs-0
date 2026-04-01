From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.mlx: 0.30.5 -> 0.31.1
Date: Wed, 01 Apr 2026 17:52:17 +0000
Message-ID: <504828.c4171919196@nixpkgs.nixlore.dev>
In-Reply-To: <504828@nixpkgs.nixlore.dev>
References: <504828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504828#issuecomment-4171919196
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was this brought up to mlx-lm project? We probably don't want to skip tests without some plan to unskip them.

Also, let's structure the series so that we first disable the test, then bump the version, so that if someone bisects, they don't stumble on a broken package.
