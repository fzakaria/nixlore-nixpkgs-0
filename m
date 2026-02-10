From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.limits: 5.6.0 -> 5.8.0
Date: Tue, 10 Feb 2026 20:21:32 +0000
Message-ID: <487455.c3880505392@nixpkgs.nixlore.dev>
In-Reply-To: <487455@nixpkgs.nixlore.dev>
References: <487455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487455#issuecomment-3880505392
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just manually checked, and this does indeed break irrd...

@mdaniels5757 the `irrd` fix was merged. The other outlier is `rapidfuzz` on Darwin due to an issue with the latest llvm update. I'm chasing that down separately.
