From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.powercalc: init at 1.20.0
Date: Fri, 26 Dec 2025 18:24:21 +0000
Message-ID: <447189.c3693208159@nixpkgs.nixlore.dev>
In-Reply-To: <447189@nixpkgs.nixlore.dev>
References: <447189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447189#issuecomment-3693208159
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of merging master you should rebase you feature branch on top of it.

A merge commit in the PR is a blocker. Note that due to a regression all component tests currently don't run. I applied https://github.com/NixOS/nixpkgs/pull/473565/commits/cab093ba3169e265931021d900146d78627013f6.patch before running the build.
