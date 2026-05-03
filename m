From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polymc: init at 8.2-unstable-2026-10-29
Date: Sun, 03 May 2026 20:40:12 +0000
Message-ID: <461881.c4367125199@nixpkgs.nixlore.dev>
In-Reply-To: <461881@nixpkgs.nixlore.dev>
References: <461881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461881#issuecomment-4367125199
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What are you trying to get ofborg to do? It will get to building your package eventually, and `nixosTests.polymc` doesn't exist, so `ofborg test` does nothing here... (well except for hitting ofborg with a task it has to evaluate)

I guess I got a brain fart and forgot that the unit tests are run at build
