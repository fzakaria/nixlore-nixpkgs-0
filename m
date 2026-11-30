From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [26.05] dhcpcd: add security patches
Date: Mon, 30 Nov 2026 05:49:23 +0000
Message-ID: <594054.r6107439053@nixpkgs.nixlore.dev>
In-Reply-To: <594054@nixpkgs.nixlore.dev>
References: <594054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594054#pullrequestreview-6107439053
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I don't think it's a safe change for a backport. For 26.05, we should instead cherry-pick the CVE fixes one by one and retain the original socket behavior. The list of commits to cherry-pick is: 5733d3c, 2f00c7b, 708b4a5, 78ea09e. All of them cleanly apply without conflicts.
