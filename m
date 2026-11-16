From: "EnovaMaker" <EnovaMaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkmanager-sstp: fix CVE-2026-91838, drop knownVulnerabilities
Date: Mon, 16 Nov 2026 00:22:09 +0000
Message-ID: <575922.c6903880412@nixpkgs.nixlore.dev>
In-Reply-To: <575922@nixpkgs.nixlore.dev>
References: <575922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575922#issuecomment-6903880412
X-GitHub-Login: EnovaMaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, fixed in d17b6cb. The hash came from `nix-prefetch-url` instead of `fetchpatch`.

Disclosure: this comment was drafted with LLM assistance (Claude, via Claude Code); I'm accountable for it.
