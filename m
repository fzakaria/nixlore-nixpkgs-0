From: "bartoostveen" <bartoostveen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sqlalchemy_1_3: create new event loop if not exists
Date: Fri, 10 Jul 2026 12:06:19 +0000
Message-ID: <540310.c4935085770@nixpkgs.nixlore.dev>
In-Reply-To: <540310@nixpkgs.nixlore.dev>
References: <540310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540310#issuecomment-4935085770
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Relevant Python docs: https://docs.python.org/3/library/asyncio-eventloop.html#:~:text=Changed%20in%20version%203.14%3A%20Raises%20a%20RuntimeError%20if%20there%20is%20no%20current%20event%20loop.
