From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tailscale: Build failure with portlist tests on NixOS 25.05 - "seek /proc/net/tcp: illegal seek"
Date: Sun, 07 Sep 2025 15:22:28 +0000
Message-ID: <438765.c3263847804@nixpkgs.nixlore.dev>
In-Reply-To: <438765@nixpkgs.nixlore.dev>
References: <438765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438765#issuecomment-3263847804
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would it (theoretically) be possible for the tests to pass on the current kernel but when you boot into new kernel, they no longer pass?

Yes, the behavior of Tailscale (not just the tests!) are conditioned by the kernel on which it is run. This is impure but unavoidable.
