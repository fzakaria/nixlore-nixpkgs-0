From: "naderhaj" <naderhaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headlamp: build Darwin bundle
Date: Mon, 30 Nov 2026 10:11:47 +0000
Message-ID: <594907.r6110247203@nixpkgs.nixlore.dev>
In-Reply-To: <594907@nixpkgs.nixlore.dev>
References: <594907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594907#pullrequestreview-6110247203
X-GitHub-Login: naderhaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built on `aarch64-darwin` using :

```
$ nix run nixpkgs#nixpkgs-review -- pr 594907
$ R=~/.cache/nixpkgs-review/pr-594907/results/headlamp-aarch64-darwin
$ ls $R/Applications/ $R/bin/
.../Applications/:
Headlamp.app

.../bin/:
headlamp

$ $R/bin/headlamp
# window opens

$ open $R/Applications/Headlamp.app
_LSOpenURLsWithCompletionHandler() failed with error -10669.

$ lsregister -f $R/Applications/Headlamp.app
$ open $R/Applications/Headlamp.app
_LSOpenURLsWithCompletionHandler() failed with error -10669.
```
