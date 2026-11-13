From: "vindeckyy" <vindeckyy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] presswork: init at 0.1.0
Date: Fri, 13 Nov 2026 05:11:40 +0000
Message-ID: <587503.c6844772897@nixpkgs.nixlore.dev>
In-Reply-To: <587503@nixpkgs.nixlore.dev>
References: <587503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587503#issuecomment-6844772897
X-GitHub-Login: vindeckyy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're right that LLM output shouldn't be pasted into comments - which is rich coming from a review that opens with 'vibe-coded' as a first word and closes with a mock `Generated with dish(brainLM-420k)` signature. Your entire review is provenance-sniffing: you never named a single defect in the derivation, never engaged with the project past its README, and closed a draft with zero actionable feedback.

'Not maintainable' is doing a lot of work for someone who hasn't opened the diff. The recipe is a pinned release tarball with a real fetchurl hash, a vendored cargoLock.lockFile, and complete meta in the standard pkgs/by-name layout. Upstream isn't a prompt dump - it's a working cupsd reimplementation shipping a release, packaging for five distros, a Homebrew tap, and a GHCR image that builds and serves IPP end-to-end.

'Notability' is a legitimate gate - I'll grant that. But you didn't say 'wait for users,' you said 'slop' and threatened a ban, because dismissing it was easier than reading a build. When the userbase exists you'll get the real review this deserves. Until then, 'I refuse to allow' is impressive from someone who has never allowed anything into this codebase either.
