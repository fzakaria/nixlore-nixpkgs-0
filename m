From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] perf: clean up, fix compliance issue
Date: Wed, 03 Sep 2025 21:44:22 +0000
Message-ID: <439229.r3182628657@nixpkgs.nixlore.dev>
In-Reply-To: <439229@nixpkgs.nixlore.dev>
References: <439229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439229#pullrequestreview-3182628657
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm a little confused. While the changes themselves look good and build, it seems as if we didn't have a libbfd-dependency for a while because of https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=dd317df072071903031ab5f91b4823858445c4a0 ?

At least the store-path doesn't have any references to libbfd when building with `withLibbfd=true;` and I don't see any relevant diff when checking the contents with diffiscope.

Am I missing something?
