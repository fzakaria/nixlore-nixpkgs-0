From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.harlequin-postgres: fix build
Date: Mon, 23 Mar 2026 19:47:57 +0000
Message-ID: <502418.c4113273948@nixpkgs.nixlore.dev>
In-Reply-To: <502418@nixpkgs.nixlore.dev>
References: <502418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502418#issuecomment-4113273948
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed that `harlequin` is also broken.
```
Checking runtime dependencies for harlequin-2.5.1-py3-none-any.whl
  - tomlkit<0.14.0,>=0.12.5 not satisfied by version 0.14.0
```
Since `harlequin` is the only consumer of `harlequin-postgres`, maybe it makes sense to fix both in one go? Non-blocking ofc.
