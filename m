From: "definfo" <definfo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wechat: refactor and switch to deb source; support wayland
Date: Mon, 19 Oct 2026 11:42:44 +0000
Message-ID: <560225.c6266390020@nixpkgs.nixlore.dev>
In-Reply-To: <560225@nixpkgs.nixlore.dev>
References: <560225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560225#issuecomment-6266390020
X-GitHub-Login: definfo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Additional note: `WeChatAppEx` is a Chromium, and currently launched under X11 by default. The wrapper below might be useful:

```
wrapProgram "$out/opt/wechat/RadiumWMPF/runtime/WeChatAppEx" \
  --add-flags "--ozone-platform=wayland" \
  --set GDK_BACKEND wayland
```
