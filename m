From: "VykosMolt" <VykosMolt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spoolman: fix static file responses with Starlette 1.0
Date: Sun, 13 Sep 2026 17:23:27 +0000
Message-ID: <560670.c5654848797@nixpkgs.nixlore.dev>
In-Reply-To: <560670@nixpkgs.nixlore.dev>
References: <560670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560670#issuecomment-5654848797
X-GitHub-Login: VykosMolt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agreed, the bump is the better fix. The build failure in your review is not this patch: on master `python312Packages.inline-snapshot` fails 3 of 1402 tests, which takes `fastapi` and then anything pinned to `python312` down with it. #562916 moves the package to the default `python3` and I have built and tested it there. Closing this in favour of #562916.
