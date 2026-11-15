From: "jeyemwey" <jeyemwey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pysim: use unversioned cmd2
Date: Sun, 15 Nov 2026 09:59:37 +0000
Message-ID: <588340.r5910114454@nixpkgs.nixlore.dev>
In-Reply-To: <588340@nixpkgs.nixlore.dev>
References: <588340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588340#pullrequestreview-5910114454
X-GitHub-Login: jeyemwey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, I'm sorry for not following the correct procedures, even [when I asked explicitly if this move would be okay](https://github.com/NixOS/nixpkgs/pull/445219#issuecomment-6397708218).

When cleaning up, I'd propose to untangle the three conflicting `pythonPackages.cmd2*` packages.

It's obviously not great as a user of the package that pySim will be broken after the merge, but I understand the circumstances that lead to this.
