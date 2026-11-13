From: "vindeckyy" <vindeckyy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] presswork: init at 0.1.0
Date: Fri, 13 Nov 2026 05:00:29 +0000
Message-ID: <587503.c6844592111@nixpkgs.nixlore.dev>
In-Reply-To: <587503@nixpkgs.nixlore.dev>
References: <587503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587503#issuecomment-6844592111
X-GitHub-Login: vindeckyy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Appreciate you taking a look. A few points in response:

**On substance**: this isn't a day-old prompt dump. presswork ships a complete cupsd reimplementation that passes the upstream OpenPrinting ipptool conformance matrix 34/0/1 and the upstream `test/5.x` stock-client suite 34/34 using unmodified CUPS binaries - the full methodology and evidence matrix are in [docs/conformance.md](https://github.com/vindeckyy/presswork/blob/main/docs/conformance.md), and CI runs the matrix on every push. If there's a specific technical problem in the derivation or the upstream code, I'll fix it - but 'vibe-coded' as a dismissal doesn't tell me what to fix.

**On the packaging**: the recipe uses a pinned release tarball with a real `fetchurl` hash, `cargoLock.lockFile` with the vendored lockfile, and full `meta` (license, platforms, mainProgram, maintainers). I read the quick-start before submitting. If something specific violates nixpkgs standards - naming it - I'll correct it immediately.

**On disclosure**: fair point - I'll note LLM assistance in the PR body per the policy.

**On notability**: understood that the project is new. That's exactly why this is a draft - it can sit until the criteria are met, and I'd rather it be judged on conformance evidence than on the repo's age alone.

What specific changes would move this toward mergeable?
