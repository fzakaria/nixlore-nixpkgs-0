From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch: fix UB causing SIGTRAP on aarch64-darwin MPS
Date: Sat, 14 Feb 2026 23:26:14 +0000
Message-ID: <489817.c3902776905@nixpkgs.nixlore.dev>
In-Reply-To: <489817@nixpkgs.nixlore.dev>
References: <489817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489817#issuecomment-3902776905
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the detailed report.
It would  be preferable to upstream this patch by opening a PR, and then using `fetchpatch` to query it.
Would you be willing to open the PR upstream?
