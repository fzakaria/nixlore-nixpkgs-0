From: "Random-Scientist" <Random-Scientist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KeePassXC: No hardware key (yubikey) option on darwin
Date: Fri, 15 May 2026 01:37:26 +0000
Message-ID: <520227.c4456125739@nixpkgs.nixlore.dev>
In-Reply-To: <520227@nixpkgs.nixlore.dev>
References: <520227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/520227#issuecomment-4456125739
X-GitHub-Login: Random-Scientist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[`pcsclite` seems to give `LONG` the right type gated on `#ifdef __APPLE__`](https://salsa.debian.org/rousseau/PCSC/-/blob/2.3.0/src/PCSC/wintypes.h?ref_type=tags#L46). My next question is how on earth this doesn't just work...
