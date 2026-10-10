From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libde265: 1.1.2 -> 1.1.3
Date: Sat, 10 Oct 2026 21:50:05 +0000
Message-ID: <563247.r5480924388@nixpkgs.nixlore.dev>
In-Reply-To: <563247@nixpkgs.nixlore.dev>
References: <563247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563247#pullrequestreview-5480924388
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

also fixes https://github.com/strukturag/libde265/security/advisories/GHSA-vm5w-mrw5-q329. very low severity, i think, but still probably worth a backport.

read through the changelog and diff; they seem fine, probably won't break anything. built `libde265` and `libde265.tests` on all three major platforms after rebasing onto a recent commit (5a9fa12151ef8e32f2de9a97daf0c019b9fb90d4) as well.

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
