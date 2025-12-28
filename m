From: "timon-schelling" <timon-schelling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphite: init at 0-unstable-2025-01-06
Date: Sun, 28 Dec 2025 23:21:57 +0000
Message-ID: <428206.c3695129714@nixpkgs.nixlore.dev>
In-Reply-To: <428206@nixpkgs.nixlore.dev>
References: <428206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428206#issuecomment-3695129714
X-GitHub-Login: timon-schelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does not run for me:
> ```


Running with X11 session I assume?
Missed some dependencies needed on X11. I don't keep X11 around. I can add the libs but can't really test it easily (xWayland might work).

```
libxkbcommon
xorg.libXcursor
xorg.libxcb
xorg.libX11
```

Might be a good idea to make X11 optional because we only support it as 'best effort' upstream.
