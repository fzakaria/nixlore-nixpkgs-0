From: "neingeist" <neingeist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tailscale: Build failure with portlist tests on NixOS 25.05 - "seek /proc/net/tcp: illegal seek"
Date: Mon, 08 Sep 2025 11:21:58 +0000
Message-ID: <438765.c3265837380@nixpkgs.nixlore.dev>
In-Reply-To: <438765@nixpkgs.nixlore.dev>
References: <438765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438765#issuecomment-3265837380
X-GitHub-Login: neingeist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is disabling the tests a no-go? It builds without passing the test suite, and as far as I'm able to see it works well on my end. That'd give us a bit of time to resolve the kernel issues, since I expect those to be a lot slower than patching the tailscale package.

@marienz mentioned [here](https://github.com/NixOS/nixpkgs/issues/438765#issuecomment-3239816312) that it's affecting real code (which you may use or not).

That's why I just downgraded the kernel for now, but @philiptaron also posted the correct kernel patch configuration. Both workarounds/fixes here: https://github.com/tailscale/tailscale/issues/16966#issuecomment-3246030218
