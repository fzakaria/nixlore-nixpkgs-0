From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] muon: 0.4.0 -> 0.5.0, unbreak on darwin, enable tests
Date: Fri, 05 Sep 2025 23:24:38 +0000
Message-ID: <435249.c3260022604@nixpkgs.nixlore.dev>
In-Reply-To: <435249@nixpkgs.nixlore.dev>
References: <435249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435249#issuecomment-3260022604
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I opted for limiting `NIX_BUILD_CORES` for the test phase on `x86_64-darwin`, which seems to work fine on the systems I was able to test, without doing each test 1-by-1.
