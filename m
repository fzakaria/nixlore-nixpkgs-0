From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] rubyPackages.nokogiri: 1.18.10 -> 1.19.4
Date: Sun, 09 Aug 2026 14:12:32 +0000
Message-ID: <550791.r4891570611@nixpkgs.nixlore.dev>
In-Reply-To: <550791@nixpkgs.nixlore.dev>
References: <550791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550791#pullrequestreview-4891570611
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Verified:
- the backport is patch-identical to the merged Master change and acceptable for `release-26.05`;
- `nixpkgs-review pr 550791` built all 78 impacted x86_64-linux packages;
- the targeted 11-case security contract passed on Ruby 3.3.10, 3.4.9, and 4.0.5.

Assisted-by: pi coding agent / Mika (OpenAI gpt-5.6-sol)

Reviewed-by: geri1701 <geri1701@users.noreply.github.com>
