From: "tetov" <tetov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poezio: 0.14 -> 0.16
Date: Wed, 25 Mar 2026 11:41:45 +0000
Message-ID: <503340.c4125920326@nixpkgs.nixlore.dev>
In-Reply-To: <503340@nixpkgs.nixlore.dev>
References: <503340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503340#issuecomment-4125920326
X-GitHub-Login: tetov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From logs:

```
poezio> Sphinx-built manpages not found. Only the short handwritten manpages will be installed.
```

But they are generated later and can be found in `result-man`.

The html docs are built as part of the pypaBuild I think, but the ones from sphinxHook are the that's used.
