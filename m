From: "turtley12" <turtley12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cartopy: fix build
Date: Fri, 08 May 2026 02:12:41 +0000
Message-ID: <517131.c4402731239@nixpkgs.nixlore.dev>
In-Reply-To: <517131@nixpkgs.nixlore.dev>
References: <517131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517131#issuecomment-4402731239
X-GitHub-Login: turtley12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is it possible to just disable the pinning tests?

Yes, there's about 35 that are falling that could be directly disabled but I believe that the way the tests are written this problem will keep coming back.
