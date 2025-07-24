From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] top-level/release-attrpaths-superset: remove __attrsFailEvaluation
Date: Thu, 24 Jul 2025 15:14:02 +0000
Message-ID: <428015.r3052101756@nixpkgs.nixlore.dev>
In-Reply-To: <428015@nixpkgs.nixlore.dev>
References: <428015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428015#pullrequestreview-3052101756
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I think most of this behavior was obviated with these two commits:

- https://github.com/NixOS/nixpkgs/commit/72f462bdbafac035a1633fe064549089c6281ecd by @infinisil
- https://github.com/NixOS/nixpkgs/pull/411525/commits/1d36c2a68046e0299086585b19c3925398c99fd4 by @jopejoe1

I do quite often want a "greedier" version of this script that's more willing to go into derivations and evaluate them, but I think forcing me to make that each time is just fine.

Reviewed-by: philiptaron <philiptaron@users.noreply.github.com>
