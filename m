From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation missing on when to add a warning to aliases
Date: Thu, 02 Apr 2026 17:21:03 +0000
Message-ID: <493853.c4179308630@nixpkgs.nixlore.dev>
In-Reply-To: <493853@nixpkgs.nixlore.dev>
References: <493853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493853#issuecomment-4179308630
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@quantenzitrone Would it be best to include warnAliases in the `meta.problems` ecosystem [now that it's a merged pr](https://github.com/NixOS/nixpkgs/pull/478539)? Because then you can customize each problem.

I was thinking of having new kind in the `meta.problems` like: `renamed-or-replaced` which would be perfect kind for rename or replaced.
