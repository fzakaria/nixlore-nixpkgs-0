From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starship: fix build on Darwin
Date: Fri, 10 Jul 2026 18:57:52 +0000
Message-ID: <540463.c4938564249@nixpkgs.nixlore.dev>
In-Reply-To: <540463@nixpkgs.nixlore.dev>
References: <540463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540463#issuecomment-4938564249
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i think this is over-complicating things, try https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+isDarwin+NIX_CFLAGS_LINK+lld&type=code

just add lld as optional darwin input and set the same attr but for lld
