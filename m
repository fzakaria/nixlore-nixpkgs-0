From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.chipwhisperer: 5.7.0 -> 6.0.0
Date: Tue, 10 Mar 2026 05:40:19 +0000
Message-ID: <490216.c4028837560@nixpkgs.nixlore.dev>
In-Reply-To: <490216@nixpkgs.nixlore.dev>
References: <490216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490216#issuecomment-4028837560
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the commit tagged 6.0.0 does not correspond to the package versioned 6.0.0 on PyPI, then the upstream deceloper is at fault. The way in which I think we should handle this case is to have the version be 6.0.0b in nixpkgs but have the Python dist-info be 6.0.0. That way breaks the least number of things possible and respects the upstream versioning (because in some sense PyPI is more downstream than the Git repo).
