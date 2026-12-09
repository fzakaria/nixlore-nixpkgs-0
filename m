From: "tutkodev" <tutkodev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] aggregateModules: Fix no-module case
Date: Wed, 09 Dec 2026 11:15:28 +0000
Message-ID: <579390.c7549191522@nixpkgs.nixlore.dev>
In-Reply-To: <579390@nixpkgs.nixlore.dev>
References: <579390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579390#issuecomment-7549191522
X-GitHub-Login: tutkodev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re-tested the rebased head (`c52845fab7`, with the native `kmod` and `strictDeps` changes) on `release-26.11` (`dd3cfca`) with a 7.4-rc6  `CONFIG_MODULES=n` kernel: same results as my test above. The VM boots with no failed units, and the merged-modules case (6.18.66 +  `v4l2loopback`) gives identical output.

 26.11 shipped with the regression (#577219)
