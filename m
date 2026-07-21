From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-26.05] spidermonkey_140: 140.9.0 -> 140.11.0
Date: Tue, 21 Jul 2026 13:50:11 +0000
Message-ID: <544210.r4745316522@nixpkgs.nixlore.dev>
In-Reply-To: <544210@nixpkgs.nixlore.dev>
References: <544210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544210#pullrequestreview-4745316522
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

seems very reasonable to backport (mostly just security fixes). built `spidermonkey_140`, `spidermonkey_140.tests`, and all direct dependents (`gjs`, `cjs`, `libpeas2`, `plowshare`) on x86_64-linux just fine.

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
