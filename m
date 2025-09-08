From: "yeldiRium" <yeldiRium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tailscale: Build failure with portlist tests on NixOS 25.05 - "seek /proc/net/tcp: illegal seek"
Date: Mon, 08 Sep 2025 14:14:59 +0000
Message-ID: <438765.c3266545700@nixpkgs.nixlore.dev>
In-Reply-To: <438765@nixpkgs.nixlore.dev>
References: <438765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438765#issuecomment-3266545700
X-GitHub-Login: yeldiRium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not contributing to solving the kernel issue, but upgrading tailscale to unstable version (1.86.4) solved this issue for me. This might just be because they changed the tests or something else, but at least it's a workaround for now.
