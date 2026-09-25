From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.mlx{,-bin,-metal}: add Darwin wheel packaging
Date: Fri, 25 Sep 2026 17:05:55 +0000
Message-ID: <524484.c5836328031@nixpkgs.nixlore.dev>
In-Reply-To: <524484@nixpkgs.nixlore.dev>
References: <524484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524484#issuecomment-5836328031
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you please update the passthru tests to avoid these spurious attributes from `callPackage`? And since you may have to push again, consider squashing some of the commits where it makes sense, some (like the one adding the missed license entry or adding a maintainer) probably rather belong to the initial commit introducing the package.

Once `passthru.tests` is fixed, I'll merge. Sorry for not spotting it right away.
