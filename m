From: "vindeckyy" <vindeckyy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] presswork: init at 0.1.0
Date: Fri, 13 Nov 2026 05:02:55 +0000
Message-ID: <587503.c6844639629@nixpkgs.nixlore.dev>
In-Reply-To: <587503@nixpkgs.nixlore.dev>
References: <587503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587503#issuecomment-6844639629
X-GitHub-Login: vindeckyy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Noted that this was closed. For the record:

**'Vibe-coded' is an assertion about provenance, not a review of content.** The derivation was submitted with a pinned release tarball, a real `fetchurl` hash, a vendored `cargoLock.lockFile`, and complete `meta` - and it follows `pkgs/by-name` layout. Upstream is a working cupsd reimplementation with published conformance evidence run in CI on every push, not generated noise. If the recipe has specific defects, they were never named - and a review that can't name a defect isn't a review.

**The LLM-policy point was fair** - disclosure is now in the PR body. It was the only actionable item in that entire comment.

**The notability point is the real one and I'll take it seriously**: a days-old project doesn't meet the bar. That part of the review is legitimate even if the delivery was hostile - I'll resubmit when the project has demonstrated usage, which is exactly what the draft state was for.

Closing a draft explicitly framed as maturing-until-criteria-met, with 'wait more than 1 day' as the opening line, tells future contributors more about this review than about the package. I'll be back when the criteria are met - and when I am, the code will speak for itself.
