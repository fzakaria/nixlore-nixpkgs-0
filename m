From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] rke2_1_31: 1.31.7+rke2r1 -> 1.31.11+rke2r1
Date: Mon, 03 Nov 2025 17:25:05 +0000
Message-ID: <439869.c3481683722@nixpkgs.nixlore.dev>
In-Reply-To: <439869@nixpkgs.nixlore.dev>
References: <439869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439869#issuecomment-3481683722
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1.31 reached EOL last week (2025-10-28) https://www.suse.com/lifecycle#rke2

So instead of backporting this, we should update it to 1.31.13 the last patch version for 1.31 - https://update.rke2.io/v1-release/channels and mark `meta.knownVulnerabilities`

Then backport to stable also drop it from nixos-unstable?

We can cherry pick this commit in that backport. and add 1.31.11 -> 1.31.13 as a different commit.
