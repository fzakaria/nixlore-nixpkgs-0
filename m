From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ciscoPacketTracer{7,8}: force xorg display mode
Date: Fri, 17 Oct 2025 08:40:18 +0000
Message-ID: <452755.r3348922588@nixpkgs.nixlore.dev>
In-Reply-To: <452755@nixpkgs.nixlore.dev>
References: <452755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452755#pullrequestreview-3348922588
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

After reading a little on the Arch wiki about this issue, I'm pretty sure we'd need to use nixpkgs built Qt libraries instead of the ones shipped with Packet Tracer if we want to run this natively on Wayland. I've tried it and I don't think it's worth it, because Qt 5 is no longer supported and packages like `libsForQt5.qtwebengine` is already marked as vulnerable with many CVEs.

Let's stick to your solution.

Reviewed-by: gepbird <gepbird@users.noreply.github.com>
