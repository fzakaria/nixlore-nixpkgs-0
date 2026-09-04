From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] python3Packages: enable structuredAttrs for packages needed for Rust
Date: Fri, 04 Sep 2026 12:44:36 +0000
Message-ID: <546248.c5540607773@nixpkgs.nixlore.dev>
In-Reply-To: <546248@nixpkgs.nixlore.dev>
References: <546248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546248#issuecomment-5540607773
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt I know you're not a big fan of individual Python package updates for `__structuredAttrs`, but it would be a big help for testing if this bulk update could be merged (via staging or python-updates?). Enabling `__structuredAttrs` on these packages clears the path to the Rust compiler in terms of strictDeps/structuredAttrs (raw Python packages only - it also needs  https://github.com/NixOS/nixpkgs/pull/558534 and a handful of non-Python PRs).

This PR has been freshly rebased (onto staging) and cleared of anything unrelated to these individual Python packages.
