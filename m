From: "DarkGuibrine" <DarkGuibrine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-26.11] keyguard: 2.3.4 -> 3.10.0
Date: Sat, 28 Nov 2026 22:21:57 +0000
Message-ID: <594729.r6100330545@nixpkgs.nixlore.dev>
In-Reply-To: <594729@nixpkgs.nixlore.dev>
References: <594729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594729#pullrequestreview-6100330545
X-GitHub-Login: DarkGuibrine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

All commits from #594072 are present; nothing was rewritten or adapted. The current version 2.3.4, which is in release-26.11, does not build and is broken (issue #568449); this version fixes that and updates the package.

Build tested OK on x86_64 and aarch64 against release-26.11.

LGTM for release-26.11.

Reviewed-by: DarkGuibrine <DarkGuibrine@users.noreply.github.com>
