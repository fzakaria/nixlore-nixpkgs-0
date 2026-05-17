From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.typepy: 1.3.4 -> 2.0.0
Date: Sun, 17 May 2026 06:02:46 +0000
Message-ID: <518591.c4469540496@nixpkgs.nixlore.dev>
In-Reply-To: <518591@nixpkgs.nixlore.dev>
References: <518591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518591#issuecomment-4469540496
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR is the breakage since this update requires to use python's standard datetime library. The python's standard datetime library is shipped python 3.9 onwards and nixpkgs does not provide 3.8 or earlier. So

- update python3Packages.tabledata to 1.3.5 (PR on #520978) needs landed
- python3Packages.simplesqlite needs to relax typepy
- python3Packages.simplesqlite needs to relax typepy
- python3Packages.pytablewriter needs to relax typepy
- python3Packages.pytest-md-report needs to relax typepy

I can create PR that does relaxing part but I think it should be shipped in the same PR, so I will take over this PR.
