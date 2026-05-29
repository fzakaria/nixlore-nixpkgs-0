From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rhodium-libre, vt323, ostrich-sans, zilla-slab, drafting-mono: use installFonts hook
Date: Fri, 29 May 2026 11:28:16 +0000
Message-ID: <525524.r4389099789@nixpkgs.nixlore.dev>
In-Reply-To: <525524@nixpkgs.nixlore.dev>
References: <525524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525524#pullrequestreview-4389099789
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently packages don't build as you use a `installFonts` command in the installPhase, even though the `installFonts` hook does that automatically, causing file conflict as both try to install the fonts.
