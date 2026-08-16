From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cmake: enable strictDeps, enable structuredAttrs
Date: Sun, 16 Aug 2026 16:33:27 +0000
Message-ID: <551850.c5308469206@nixpkgs.nixlore.dev>
In-Reply-To: <551850@nixpkgs.nixlore.dev>
References: <551850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551850#issuecomment-5308469206
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some of my recent PRs I initially missed that shell scripts were not being patched (needed to add `bashNonInteractive` in `buildInputs` with `strictDeps`), so I drafted my relevant open PRs to check if CA hashes don't change before the get merged and problems show up at a later date. I'll be going through them soonish.
