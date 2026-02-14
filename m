From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: cleanup fetchFromGitLab default value
Date: Sat, 14 Feb 2026 03:17:23 +0000
Message-ID: <478670.r3800571421@nixpkgs.nixlore.dev>
In-Reply-To: <478670@nixpkgs.nixlore.dev>
References: <478670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478670#pullrequestreview-3800571421
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The whole assertions (or warnings) system is pretty unnecessary. Just remove the duplicate code in the treewide and leave the builder as is.
