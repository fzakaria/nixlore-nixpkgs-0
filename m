From: "picogeyer" <picogeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tailscale: Build failure with portlist tests on NixOS 25.05 - "seek /proc/net/tcp: illegal seek"
Date: Sun, 07 Sep 2025 07:30:14 +0000
Message-ID: <438765.c3263557512@nixpkgs.nixlore.dev>
In-Reply-To: <438765@nixpkgs.nixlore.dev>
References: <438765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438765#issuecomment-3263557512
X-GitHub-Login: picogeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ah thanks, I suspected it might be something like that. Maybe the tests run against the currently running kernel instead of the patched one?

So you basically have to disable/remove tailscale from your config, reboot to the new kernel and then enable it again?
