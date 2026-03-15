From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.11] adguardhome: 0.107.71 -> 0.107.73
Date: Sun, 15 Mar 2026 18:45:03 +0000
Message-ID: <500169.r3950510477@nixpkgs.nixlore.dev>
In-Reply-To: <500169@nixpkgs.nixlore.dev>
References: <500169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500169#pullrequestreview-3950510477
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Could you please follow the backporting guidelines and use `git cherry-pick -x` so we track the origin of each commit?

Backporting 2ac68f6c40bda4ffa04ffdd516697a7842efcc2e in addition of 9e1cc056207e0d6ca2eb9222f60065fa6680b810 would avoid the conflict.
