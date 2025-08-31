From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/phpfpm: set systemd Type to notify-reload when possible
Date: Sun, 31 Aug 2025 21:48:37 +0000
Message-ID: <434262.c3240436213@nixpkgs.nixlore.dev>
In-Reply-To: <434262@nixpkgs.nixlore.dev>
References: <434262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434262#issuecomment-3240436213
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You might also be able to set [`WatchdogSec=`](https://www.freedesktop.org/software/systemd/man/latest/systemd.service.html#WatchdogSec=), maybe derived from the php interval (times 2?), and/or vice versa.

(not a blocker)
