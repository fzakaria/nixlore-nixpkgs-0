From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hell: fix
Date: Tue, 03 Mar 2026 18:41:27 +0000
Message-ID: <496285.c3992906414@nixpkgs.nixlore.dev>
In-Reply-To: <496285@nixpkgs.nixlore.dev>
References: <496285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496285#issuecomment-3992906414
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears that the package maintainer no longer uploads the latest version to Hackage and opted to release via GitHub instead. We should probably switch to those instead by overrding the source to a manually maintained fetchfromgithub or the like. The latest versions don't seem to have the bounds issue in question.

Unfortunately, there also does not seem to be any way to report issue upstream (since hackage releases would be useful…).
