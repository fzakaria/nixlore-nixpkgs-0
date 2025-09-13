From: "b-levin" <b-levin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tailscale: Build failure with portlist tests on NixOS 25.05 - "seek /proc/net/tcp: illegal seek"
Date: Sat, 13 Sep 2025 14:59:00 +0000
Message-ID: <438765.c3288495658@nixpkgs.nixlore.dev>
In-Reply-To: <438765@nixpkgs.nixlore.dev>
References: <438765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438765#issuecomment-3288495658
X-GitHub-Login: b-levin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was running into this on 25.05. Now that the packages are in the cache, I am also able to rebuild my NixOS systems without issue. Not sure if it would be appropriate to mark this as closed without fixing the kernel itself though.
