From: "geezuh" <geezuh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tailscale: Build failure with portlist tests on NixOS 25.05 - "seek /proc/net/tcp: illegal seek"
Date: Wed, 10 Sep 2025 00:56:15 +0000
Message-ID: <438765.c3272828220@nixpkgs.nixlore.dev>
In-Reply-To: <438765@nixpkgs.nixlore.dev>
References: <438765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438765#issuecomment-3272828220
X-GitHub-Login: geezuh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am not sure what's the deal here. People already are on broken kernel, and we're not able to disable tailscale test for that very kernel to unblock updates? Imagine something like Redhat Enterprise Linux would have a broken update path like this because of some bug and some weird RPM would stall further upgrades? Are we afraid that without a test we'll have bad tailscale? We already identified it has nothing to do with tailscale. Someone should probably add some code to the test to just skip if it is a run on a broken kernel version and that would unblock many users once a new kernel is released. C'mon, let's do it.

shut up, nerd
