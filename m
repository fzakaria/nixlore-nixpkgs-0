From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] presswork: init at 0.1.0
Date: Fri, 13 Nov 2026 05:20:58 +0000
Message-ID: <587503.c6844912166@nixpkgs.nixlore.dev>
In-Reply-To: <587503@nixpkgs.nixlore.dev>
References: <587503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587503#issuecomment-6844912166
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One more thing for the record: nobody - you included - has reviewed the content of this diff. Every claim in that first comment was made without opening a single file. That is the entirety of the 'review' nixpkgs gave this package. When someone actually looks at it, they'll find the slop-free version of what was described.

I did review the diff, which is how I know this is a very badly-coded derivation. I am not going to justify the "effort" your LLM put in by reviewing it thoroughly, as it doesn't deserve my time. Also, please try to speak like a human, your previous comment reads LLM-generated as well.

> 'Not maintainable' is doing a lot of work for someone who hasn't opened the diff. The recipe is a pinned release tarball with a real fetchurl hash, a vendored cargoLock.lockFile, and complete meta in the standard pkgs/by-name layout.

* Don't use `rec`
* Use `fetchFromGitHub`
* Don't vendor Cargo.lock, use the cargo deps fetcher that means we don't have to do it.
* Fix the lints and formatting issues
* don't use `meta = with lib;`
* use the license combinators in `meta.licenses`
* Remove all the LLM comments

> Upstream isn't a prompt dump - it's a working cupsd reimplementation shipping a release, packaging for five distros, a Homebrew tap, and a GHCR image that builds and serves IPP end-to-end.

I do not care what you think this is, this is a prompt dump. Your packaging is something anyone can do, it doesn't imply legitimacy. Shipping a release doesn't imply anything, nixpkgs ships plenty of packages that are untagged for various reasons.

> Until then, 'I refuse to allow' is impressive from someone who has never allowed anything into this codebase either.
I've gained the trust of the community and have commit bit, so I've been able to merge hundreds of others' PRs to nixpkgs, and created hundreds myself(including ~200 before commit bit, not like I'm just merging my own stuff!). What's that about "not allowed anything to this repo"? I've worked on nixpkgs for over 3 years now, I daresay I know what I'm talking about.

👩 Generated with dish(brainLM-420k) 1.0 👩
