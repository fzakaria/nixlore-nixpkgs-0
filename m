From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] python3Packages.click: 8.1.8 -> 8.2.1
Date: Wed, 06 Aug 2025 14:46:26 +0000
Message-ID: <425929.c3160485622@nixpkgs.nixlore.dev>
In-Reply-To: <425929@nixpkgs.nixlore.dev>
References: <425929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425929#issuecomment-3160485622
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backed out due to lack of support in [click-repl](https://github.com/click-contrib/click-repl/issues/128), which transitively breaks celery. Will leave the revert around, so we can return to it, once click-repl is ready.
