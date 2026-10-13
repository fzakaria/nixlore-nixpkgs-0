From: "Letgamer" <Letgamer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] magicq: 1.9.7.3 -> 1.9.9.0
Date: Tue, 13 Oct 2026 20:13:55 +0000
Message-ID: <572437.c6154291695@nixpkgs.nixlore.dev>
In-Reply-To: <572437@nixpkgs.nixlore.dev>
References: <572437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572437#issuecomment-6154291695
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works fine for me, although I have to override the style like that:
```bash
QT_STYLE_OVERRIDE=Fusion ./result/bin/magicq
```
Because otherwise I get a QT ABI version mismatch.
It also works with Wayland and X11/XWayland for me
