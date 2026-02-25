From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking] boost 1.89 update build failures
Date: Wed, 25 Feb 2026 18:25:43 +0000
Message-ID: <485826.c3961168549@nixpkgs.nixlore.dev>
In-Reply-To: <485826@nixpkgs.nixlore.dev>
References: <485826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485826#issuecomment-3961168549
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `ncmpcpp` has added support upstream ([ncmpcpp/ncmpcpp#636](https://github.com/ncmpcpp/ncmpcpp/pull/636)) however has not made a release with this commit

I just tried to build with boost and encountered errors reported upstream:

- https://github.com/ncmpcpp/ncmpcpp/pull/636#issuecomment-3961049181

Since upstream doesn't seem very active, I'm making it use boost 187 here:

- https://github.com/NixOS/nixpkgs/pull/494110
