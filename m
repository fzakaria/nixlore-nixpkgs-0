From: "wrvsrx" <wrvsrx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wemeet: fix Wayland crash caused by XSetInputFocus
Date: Sat, 08 Nov 2025 08:33:55 +0000
Message-ID: <459399.r3437794229@nixpkgs.nixlore.dev>
In-Reply-To: <459399@nixpkgs.nixlore.dev>
References: <459399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459399#pullrequestreview-3437794229
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I tested it on niri 25.08 after fixing the hash.

1.  When start screensharing, wemeet open a lot of green windows. If I close them, `./result/bin/wemeet` crash after stoping screenshare based on DMA.
2.  Other people in the meeting saw strange visuals/images (see screenshot).

    ![Screenshot_2025-11-08-16-29-21-794_com tencent wemeet app](https://github.com/user-attachments/assets/5de5d7e7-9e9a-440a-8b8e-fed6a3de77ba)
