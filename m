From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/terminfo: Fix less in systemd stage 1
Date: Tue, 21 Apr 2026 18:48:32 +0000
Message-ID: <511313.c4291006734@nixpkgs.nixlore.dev>
In-Reply-To: <511313@nixpkgs.nixlore.dev>
References: <511313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511313#issuecomment-4291006734
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just to get this right: this would only really be useful for tests where these commands might be invoked via the test driver, right? If yes, maybe we shouldn't enable this globally but just for tests.

This is useful for any person trying to run e.g. `journalctl` in initramfs recovery mode to debug issues (like I was a few days ago where I encountered this bug and had to painfully work around it)

Adding the `linux` (and similar basic) terminfo should probably not be conditional (if I'm understanding correctly what you're suggesting)
