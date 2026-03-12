From: "taranarmo" <taranarmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] julia_110{,-bin}: 1.10.10 -> 1.10.11
Date: Thu, 12 Mar 2026 12:32:46 +0000
Message-ID: <498871.c4046409211@nixpkgs.nixlore.dev>
In-Reply-To: <498871@nixpkgs.nixlore.dev>
References: <498871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498871#issuecomment-4046409211
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> this sort of thing be hardware-dependent

I just built it on i7-10750H with no issues. This might also be load-dependent, BTW on GH actions runner's it failed on FileWatching testset, similar on aarch64 ofborg while x86 was built fine. Shall I mark these tests as flaky and disable them?
