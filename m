From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cross-compiled nginx: HTTP/2 SSL bad header
Date: Wed, 27 Aug 2025 20:40:54 +0000
Message-ID: <437626.c3229681752@nixpkgs.nixlore.dev>
In-Reply-To: <437626@nixpkgs.nixlore.dev>
References: <437626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437626#issuecomment-3229681752
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch fixes the issue and it's 4+ years old by now? https://github.com/openwrt/packages/blob/master/net/nginx/patches/nginx/104-endianness_fix.patch has this issue existed for such a long time without no one noticing it?
