From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] ceph: 20.2.2 -> 20.2.3
Date: Thu, 20 Aug 2026 05:41:51 +0000
Message-ID: <553832.c5351853660@nixpkgs.nixlore.dev>
In-Reply-To: <553832@nixpkgs.nixlore.dev>
References: <553832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553832#issuecomment-5351853660
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For what it's worth, I actually did check the upgrade 20.2.2 -> 20.2.3 on our staging cluster, and not just the NixOS test this time around (due to the rgw cpu shard bug which we were carrying around a patch for in-house) -- but I certainly don't *usually* do that for minor version upgrades, only major ones. If we *want* to actually do that in the future, I'm certainly open to discussing it! :)
