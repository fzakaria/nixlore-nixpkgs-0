From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: tests.fetchtorrent.{http,magnet}-link-rqbit
Date: Sat, 09 Aug 2025 10:54:42 +0000
Message-ID: <432001.c3170606808@nixpkgs.nixlore.dev>
In-Reply-To: <432001@nixpkgs.nixlore.dev>
References: <432001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432001#issuecomment-3170606808
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

...having written all of that, I can see the rqbit case is _just_ bugged: it also doesn't run the `postFetch` and `postUnpack` hooks.  But the code for fixing this is mostly written for passing to the `--finish` argument of `transmission-cli`.
