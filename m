From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waymore: 6.5 -> 8.9
Date: Mon, 15 Jun 2026 00:26:47 +0000
Message-ID: <531811.r4493856795@nixpkgs.nixlore.dev>
In-Reply-To: <531811@nixpkgs.nixlore.dev>
References: <531811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531811#pullrequestreview-4493856795
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Instead of just displaying its version but online version check runs and shows whether your version is `latest` or `outdated`
https://github.com/xnl-h4ck3r/waymore/blob/v8.9/waymore/waymore.py#L710-L718

test version script needs to change but it shows

```console
$ /nix/store/lhbrbjyq5lvwhslxpi0j3g7zjv506bz9-waymore-8.9/bin/waymore --version
Current waymore version 8.9 (latest)
```

as expected.

Reviewed-by: applePrincess <applePrincess@users.noreply.github.com>
