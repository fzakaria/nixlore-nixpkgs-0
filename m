From: "wrvsrx" <wrvsrx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wemeet: fix Wayland crash caused by XSetInputFocus
Date: Sat, 08 Nov 2025 09:40:24 +0000
Message-ID: <459399.c3506309379@nixpkgs.nixlore.dev>
In-Reply-To: <459399@nixpkgs.nixlore.dev>
References: <459399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459399#issuecomment-3506309379
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I test your PR with old wemeet-wayland-screenshare and found that `./result/bin/wemeet` works well when using SHM screenshare (I patch my niri with https://github.com/YaLTeR/niri/pull/1791, so my niri support SHM sharing). Can you only fix XSetInputFocus in this PR? Then I can approve it.

You can open another PR to add DMA screenshare for wayland 🤔.
