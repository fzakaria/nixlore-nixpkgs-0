From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytestCheckHook: reduce parentheses for -m and -k options
Date: Sat, 19 Jul 2025 13:38:16 +0000
Message-ID: <426649.c3092356701@nixpkgs.nixlore.dev>
In-Reply-To: <426649@nixpkgs.nixlore.dev>
References: <426649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426649#issuecomment-3092356701
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One hacky solution that seems like it would work: `not (not not needs_internet)` - aka put two nots into each set of parentheses we create...
