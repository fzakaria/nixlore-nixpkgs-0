From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python314Packages.ploomber-core: disable outdated tests; ...ploomber-extension:drop
Date: Tue, 24 Feb 2026 03:39:04 +0000
Message-ID: <491152.c3948732387@nixpkgs.nixlore.dev>
In-Reply-To: <491152@nixpkgs.nixlore.dev>
References: <491152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491152#issuecomment-3948732387
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked 15 of the failing builds at random. All 15 are either failing on Hydra's unstable jobset, or are queued on the unstable jobset but failing on the staging-next jobset.
