From: "wishstudio" <wishstudio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.luaossl: mark broken for lua 5.5
Date: Wed, 06 May 2026 05:37:55 +0000
Message-ID: <517070.c4385420787@nixpkgs.nixlore.dev>
In-Reply-To: <517070@nixpkgs.nixlore.dev>
References: <517070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517070#issuecomment-4385420787
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I feel the knot-resolver problems are unrelated here:
```
knot-resolver_5> [net   ] bind to '127.0.0.1@48758' (TCP): Operation not permitted
knot-resolver_5> [net   ] bind to '127.0.0.1@48558' (TCP): Operation not permitted
knot-resolver_5> [net   ] bind to '127.0.0.1@49557' (TCP): Operation not permitted
knot-resolver_5> [net   ] bind to '127.0.0.1@42803' (TCP): Operation not permitted
knot-resolver_5> [system] error while loading config: ...714615/knot-resolver-5.7.6/modules/daf/daf_http.test.lua:24: unable to bind a port for HTTP module (1000 attempts) (workdir '/nix/build/nix-6613-2230714615/tmp.n5vHGTY70U')
```
