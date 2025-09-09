From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-continuwuity: 0.5.0-rc.6 -> 0.5.0-rc.7
Date: Tue, 09 Sep 2025 08:51:38 +0000
Message-ID: <440963.c3269595458@nixpkgs.nixlore.dev>
In-Reply-To: <440963@nixpkgs.nixlore.dev>
References: <440963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440963#issuecomment-3269595458
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Honestly I'm not sure. There's perhaps some other middle ground here.

My understanding is that the runtime error is being caused because jemallocator (being used in continuwuity) and rocksdb both use different revisions of jemalloc. jemallocator uses https://github.com/tikv/jemalloc instead of whatever's there in nixpkgs. What do you think @glasgow-haskell-omelette
