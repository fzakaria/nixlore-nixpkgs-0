From: "picogeyer" <picogeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tailscale: Build failure with portlist tests on NixOS 25.05 - "seek /proc/net/tcp: illegal seek"
Date: Sun, 07 Sep 2025 13:51:33 +0000
Message-ID: <438765.c3263792399@nixpkgs.nixlore.dev>
In-Reply-To: <438765@nixpkgs.nixlore.dev>
References: <438765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438765#issuecomment-3263792399
X-GitHub-Login: picogeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Maybe the tests run against the currently running kernel instead of the patched one?
> 
> How could it be any different? The patched kernel only becomes effective once it is running, which requires a reboot.

I suppose there's no better way to handle this then? Would it (theoretically)  be possible for the tests to pass on the current kernel but when you boot into new kernel, they no longer pass?
