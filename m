From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: beets: reflink not working
Date: Tue, 23 Sep 2025 18:36:06 +0000
Message-ID: <437308.c3325130842@nixpkgs.nixlore.dev>
In-Reply-To: <437308@nixpkgs.nixlore.dev>
References: <437308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437308#issuecomment-3325130842
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If that won't work out we can add that `reflink` dependency unconditionally.

Given that `pyreflink` only depends on `cffi` and beets already has `cffi` in its closure, I would not mind adding it unconditionally. Also it's less than 200 lines of code.
