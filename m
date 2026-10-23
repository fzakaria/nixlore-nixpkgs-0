From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] consul: 2.0.4 -> 2.1.0, use finalAttrs, add versionCheck
Date: Fri, 23 Oct 2026 15:17:47 +0000
Message-ID: <577893.r5630342630@nixpkgs.nixlore.dev>
In-Reply-To: <577893@nixpkgs.nixlore.dev>
References: <577893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577893#pullrequestreview-5630342630
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Looks good overall, I have only one change request below.

Upstream changelog looks good: https://github.com/hashicorp/consul/releases/tag/v2.1.0

Also includes reference to multiple security CVEs.

The "BREAKING CHANGES" are mostly about `iptables` -> `nftables` , and enterprise-only request size limits.
