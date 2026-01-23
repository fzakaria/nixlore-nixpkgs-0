From: "erooke" <erooke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] python3Packages.marimo: 0.15.2 -> 0.19.5
Date: Fri, 23 Jan 2026 23:28:04 +0000
Message-ID: <443053.r3700102921@nixpkgs.nixlore.dev>
In-Reply-To: <443053@nixpkgs.nixlore.dev>
References: <443053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443053#pullrequestreview-3700102921
X-GitHub-Login: erooke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, 3.14 will be broken until msgspec is updated

As it is right now it won't build locally for me on 3.14, 3.13, 3.12, or 3.11. I'm assuming this is more or less expected:

```
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for marimo-0.19.5-py3-none-any.whl
  - msgspec>=0.20.0 not satisfied by version 0.19.0
```

The changes look good to me but I haven't run it locally due to this.

edit: it's showing that I requested changes, which was not my intention :sweat_smile:
