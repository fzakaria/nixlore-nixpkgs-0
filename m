From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-25.11] lib.licenses: add compound licenses
Date: Sat, 25 Apr 2026 05:10:30 +0000
Message-ID: <512665.c4318133539@nixpkgs.nixlore.dev>
In-Reply-To: <512665@nixpkgs.nixlore.dev>
References: <512665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512665#issuecomment-4318133539
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not backportable, as this is definitely breaking for anyone who uses `lib.licenses` directly.

There's also really no rush to backport a practically cosmetic change.
