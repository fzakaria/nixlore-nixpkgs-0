From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bacon: 3.25.0 -> 3.26.0
Date: Sun, 27 Sep 2026 07:08:19 +0000
Message-ID: <567166.c5853651880@nixpkgs.nixlore.dev>
In-Reply-To: <567166@nixpkgs.nixlore.dev>
References: <567166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567166#issuecomment-5853651880
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @GaetanLepage Could you please report these test failures upstream? If this is really something that is currently expected to fail on Darwin, they should be either put behind a conditional compilation flag or fixed otherwise. This would also allow us to link to that issue in the comments, so it is easy to follow up on this later.

In this case it's caused by the sandbox. Rebuilding with `--option sandbox false` works fine.
