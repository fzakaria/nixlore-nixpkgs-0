From: "antifuchs" <antifuchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flood: fix pnpmDeps hash
Date: Mon, 21 Jul 2025 12:28:51 +0000
Message-ID: <427114.r3037882168@nixpkgs.nixlore.dev>
In-Reply-To: <427114@nixpkgs.nixlore.dev>
References: <427114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427114#pullrequestreview-3037882168
X-GitHub-Login: antifuchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Confirmed that this builds on linux for me now, and fails on darwin. I would suggest marking the package as broken on Darwin due to the subsequent prune-related build failure.

Reviewed-by: antifuchs <antifuchs@users.noreply.github.com>
