From: "DESPsyched" <DESPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python313Packages.python-etcd
Date: Thu, 15 Jan 2026 09:41:20 +0000
Message-ID: <480064.c3753795716@nixpkgs.nixlore.dev>
In-Reply-To: <480064@nixpkgs.nixlore.dev>
References: <480064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480064#issuecomment-3753795716
X-GitHub-Login: DESPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It fails for us as well. I'll raise a PR to move etcd into `optional-dependencies` which should partially mitigate this issue (at least for folks who don't use it).
