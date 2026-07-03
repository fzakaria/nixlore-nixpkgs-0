From: "Nomobyte" <Nomobyte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: krita: krita crashes with "Segmentation fault (core dumped)" when copying a layer using the transform tool
Date: Fri, 03 Jul 2026 18:14:57 +0000
Message-ID: <538073.c4878553503@nixpkgs.nixlore.dev>
In-Reply-To: <538073@nixpkgs.nixlore.dev>
References: <538073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/538073#issuecomment-4878553503
X-GitHub-Login: Nomobyte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose you are right. I made tables because the reply I wrote first was hard to understand.

Symbol meanings:
- ✔️ Krita works fine
- ❌ Krita crashed
- ❓not tested

Also, AI means AppImage.

#### NixOS 26.11 (Zokor)
|DE     |AI 5.3.2.1|AI 6.0.2.1|Native|
|---------|------------|-------------|--------|
|Plasma X11|  ✔️ |  ✔️ |  ✔️ |
|Plasma Wayland|  ✔️ |  ✔️ |  ✔️ |
| XFCE | ✔️ |  ❌ |  ❌ |

#### Debian 13.5.0
|DE|AI 5.3.2.1|AI 6.0.2.1|Native|
|---|---|---|---|
|XFCE|  ✔️ |  ✔️ | ❓|

As you said, this is most likely a bug in XFCE. I do not know how to reproduce the crash in an easier way, but if it exists, then it will probably affect other software in XFCE as well.
