From: "tasiaiso" <tasiaiso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tailscale: Build failure with portlist tests on NixOS 25.05 - "seek /proc/net/tcp: illegal seek"
Date: Mon, 08 Sep 2025 11:00:34 +0000
Message-ID: <438765.c3265763061@nixpkgs.nixlore.dev>
In-Reply-To: <438765@nixpkgs.nixlore.dev>
References: <438765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438765#issuecomment-3265763061
X-GitHub-Login: tasiaiso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is disabling the tests a no-go? It builds without passing the test suite, and as far as I'm able to see it works well on my end. That'd give us a bit of time to resolve the kernel issues, since I expect those to be a lot slower than patching the tailscale package.

Do we know if there are other packages that are being affected by this regression? As far as I'm aware this is the only one.

https://github.com/NixOS/nixpkgs/pull/435405#issuecomment-3233415820
