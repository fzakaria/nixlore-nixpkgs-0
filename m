From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spidermonkey_140: 140.13.0 -> 140.14.0
Date: Wed, 26 Aug 2026 20:45:46 +0000
Message-ID: <555787.r5034921853@nixpkgs.nixlore.dev>
In-Reply-To: <555787@nixpkgs.nixlore.dev>
References: <555787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555787#pullrequestreview-5034921853
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

seems fine. the diff is tiny and looks sane. built `spidermonkey_140`, `spidermonkey_140.tests`, and all direct dependents (`gjs`, `cjs`, `plowshare`, `libpeas2`) just fine on x86_64-linux and aarch64-linux.

based on bugzilla ids, this seems to fix CVE-2026-74936 and CVE-2026-74976.

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
