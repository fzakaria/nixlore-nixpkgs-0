From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/release-combined: remove boot-stage1
Date: Fri, 16 Oct 2026 09:22:11 +0000
Message-ID: <574756.c6212342945@nixpkgs.nixlore.dev>
In-Reply-To: <574756@nixpkgs.nixlore.dev>
References: <574756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574756#issuecomment-6212342945
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> /cc @aszlig who maintains the test, though maybe not really anymore 😅

~~Haven't dug into the systemd initramfs in detail yet, but if `pivot_root` and/or cleanup is no longer needed, we could drop the test.~~ Edit: Misread, I should go to sleep first. So yes, I think porting the test to systemd initramfs would probably be a good idea. Will look at it after some sleep.
