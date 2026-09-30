From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-26.05] spidermonkey_140: 140.14.0 -> 140.16.0
Date: Wed, 30 Sep 2026 19:58:07 +0000
Message-ID: <566184.r5371316345@nixpkgs.nixlore.dev>
In-Reply-To: <566184@nixpkgs.nixlore.dev>
References: <566184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566184#pullrequestreview-5371316345
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

built `spidermonkey_140`, `spidermonkey_140.tests`, and all direct reverse dependencies (`gjs`, `cjs`, `plowshare`, `libpeas2`) on {x86_64,aarch64}-linux after rebasing onto the merge base of staging-26.05 and staging-next-26.05 (ddacd3139a986356bbf1f80db94da1086a5c2f45). things seem fine.

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
