From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] paretosecurity: 0.2.38 -> 0.3.2
Date: Thu, 07 Aug 2025 00:39:22 +0000
Message-ID: <431393.r3094711898@nixpkgs.nixlore.dev>
In-Reply-To: <431393@nixpkgs.nixlore.dev>
References: <431393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431393#pullrequestreview-3094711898
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Running `git cherry-pick -x 909e0bf78bed63383d655d22b1a5754d8cba2f6b a667834a5fe2e18dd4405ddc19679dae7566c4b1` (i.e. backporting the old bump in the same PR) could have eliminated the warning, but LGTM.

Reviewed-by: mdaniels5757 <mdaniels5757@users.noreply.github.com>
