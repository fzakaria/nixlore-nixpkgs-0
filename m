From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] z3: 4.15.4 -> 4.15.7
Date: Thu, 12 Feb 2026 05:58:37 +0000
Message-ID: <489314.c3888837350@nixpkgs.nixlore.dev>
In-Reply-To: <489314@nixpkgs.nixlore.dev>
References: <489314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489314#issuecomment-3888837350
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All the haskellPackages were already failing. python313Packages.deal-solver is new, as well as simbaplusplus which seems like an API change in z3 that is responsible.
