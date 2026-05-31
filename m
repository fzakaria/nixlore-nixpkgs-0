From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waylyrics: 0.3.21 -> 0.4.6
Date: Sun, 31 May 2026 11:19:28 +0000
Message-ID: <523964.c4586523627@nixpkgs.nixlore.dev>
In-Reply-To: <523964@nixpkgs.nixlore.dev>
References: <523964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523964#issuecomment-4586523627
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried several ways but cannot get around

```
** (io.github.waylyrics.Waylyrics:182607): WARNING **: 19:18:04.932: Failed to initialize layer surface, GTK4 Layer Shell may have been linked after libwayland.
** Message: 19:18:04.932: Move gtk4-layer-shell before libwayland-client in the linker options.
** Message: 19:18:04.932: You may be able to fix with without recompiling by setting LD_PRELOAD=/path/to/libgtk4-layer-shell.so
** Message: 19:18:04.932: See https://github.com/wmww/gtk4-layer-shell/blob/main/linking.md for more info
```
