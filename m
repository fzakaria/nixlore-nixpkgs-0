From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/linux-kernel: resuming from suspend triggers shutdown/poweroff
Date: Sun, 25 Oct 2026 14:21:58 +0000
Message-ID: <577729.c6398809383@nixpkgs.nixlore.dev>
In-Reply-To: <577729@nixpkgs.nixlore.dev>
References: <577729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/577729#issuecomment-6398809383
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed a potentially related problem where pressing the power button, which usually suspends my machine, triggers a shutdown. The [fix](https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=ab06eb9204010c61e754bf4e71ee6f554584714d) for that is queued for 6.18.
