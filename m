From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zram-generator: do not restart on switch
Date: Sat, 28 Mar 2026 08:38:41 +0000
Message-ID: <504305.c4147628363@nixpkgs.nixlore.dev>
In-Reply-To: <504305@nixpkgs.nixlore.dev>
References: <504305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504305#issuecomment-4147628363
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah. I have to do this once: `sudo sh -c 'echo 1 > /sys/block/zram0/reset'`?
