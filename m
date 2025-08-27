From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: 1.86.4 -> 1.86.5
Date: Wed, 27 Aug 2025 19:09:35 +0000
Message-ID: <437536.c3229436620@nixpkgs.nixlore.dev>
In-Reply-To: <437536@nixpkgs.nixlore.dev>
References: <437536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437536#issuecomment-3229436620
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there anything we can do to fix this, or is it kernel issues that would need to wait for a new kernel release? Don't want to merge with tests like that failing.

It's on master if you happen to be running a recent 6.12 kernel. Environmental issue, really. Try a build with `nixpkgs-review` if you're on Linux.
