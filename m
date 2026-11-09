From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinny-desktop: fix freeze on startup
Date: Mon, 09 Nov 2026 23:02:47 +0000
Message-ID: <580784.c6753817628@nixpkgs.nixlore.dev>
In-Reply-To: <580784@nixpkgs.nixlore.dev>
References: <580784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580784#issuecomment-6753817628
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding `gst-plugins-good` by itself fixes Cinny freezing at startup for me.

Adding `gst-plugins-bad` on top of that does not seem as important (?) but it gets rid of
```
WebKit wasn't able to find a WebVTT encoder. Subtitles handling will be degraded unless gst-plugins-bad is installed.
```

Edit: I found `gst-libav` is needed to play certain videos. Perhaps the same is true of `gst-plugins-ugly`.
