From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreutils: 9.8 -> 9.9
Date: Fri, 09 Jan 2026 21:04:06 +0000
Message-ID: <460517.c3730562500@nixpkgs.nixlore.dev>
In-Reply-To: <460517@nixpkgs.nixlore.dev>
References: <460517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460517#issuecomment-3730562500
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says it broke `coreutils.binlore` build on `staging` as:

```
$ nix build --no-link -f. -L coreutils.binlore
coreutils> error: Tried to synthesize execer lore for missing file: /nix/store/qd21i799w7gkmh92r2d04hbwd8cjd2zg-coreutils-9.9/bin/runcon
```
