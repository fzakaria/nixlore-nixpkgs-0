From: "Peronia" <Peronia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rss-bridge-cli: throws `The FileCache path is not writable: lib/../cache/` on invocation
Date: Thu, 11 Jun 2026 14:24:31 +0000
Message-ID: <467012.c4681595897@nixpkgs.nixlore.dev>
In-Reply-To: <467012@nixpkgs.nixlore.dev>
References: <467012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467012#issuecomment-4681595897
X-GitHub-Login: Peronia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Next hint: It seems to trigger only if sqlite as cache is used. I removed this lines from my config above and _rss-brigde_ is working as expexted.
```nix
type = "sqlite";
SQLiteCache.file = "${config.services.rss-bridge.config.FileCache.path}/cache.sqlite";
```
