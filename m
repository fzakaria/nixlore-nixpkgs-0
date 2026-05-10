From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nodriver: fix non-utf-8 source byte for python 3.14
Date: Sun, 10 May 2026 13:07:00 +0000
Message-ID: <518690.c4415360287@nixpkgs.nixlore.dev>
In-Reply-To: <518690@nixpkgs.nixlore.dev>
References: <518690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518690#issuecomment-4415360287
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-review refuses to run on this PR since it has a small problem with the diff:

```
UnicodeDecodeError: 'utf-8' codec can't decode byte 0xb1 in position 1237: invalid start byte
```
