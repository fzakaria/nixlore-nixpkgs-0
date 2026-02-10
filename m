From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rollo-printer: init at 1.8.4
Date: Tue, 10 Feb 2026 22:11:08 +0000
Message-ID: <464258.c3881014626@nixpkgs.nixlore.dev>
In-Reply-To: <464258@nixpkgs.nixlore.dev>
References: <464258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464258#issuecomment-3881014626
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, so the driver only appears to compile under x86_64-linux. This seems in contradiction to the driver's web page, and especially as I can run the binary package on a Raspberry Pi 3.

I wonder if we need to do something specific in the `makeFlags` to fix this under non-x86 architectures?
