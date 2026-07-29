From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] svgcleaner: fix version
Date: Wed, 29 Jul 2026 10:25:07 +0000
Message-ID: <546503.c5116471540@nixpkgs.nixlore.dev>
In-Reply-To: <546503@nixpkgs.nixlore.dev>
References: <546503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546503#issuecomment-5116471540
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, i am agree with dropping this, dependent's upstream seems to not trust this anyway see `libkdegames`'s `/src/carddecks/CMakeLists.txt` for instance. (they're disabling it because it corrupts output). 

More importantly both treat `svgcleaner` as optional dependency and dropping this does not cause any build failure.
