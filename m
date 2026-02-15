From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flac: move CXXFLAGS into env for structuredAttrs
Date: Sun, 15 Feb 2026 19:16:23 +0000
Message-ID: <490782.c3905033462@nixpkgs.nixlore.dev>
In-Reply-To: <490782@nixpkgs.nixlore.dev>
References: <490782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490782#issuecomment-3905033462
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @SFrijters, this PR comes a bit out of the blue for me. Do you have a link to something that explains the structuredAttrs effort, how it interacts with `mkDerivation`, and why moving things into `env` works? I maintain a few packages but I don’t follow all developments in Nixpkgs closely. I’ve seen structuredAttrs mentioned before, but I don’t know enough about it to review changes related to it. I found [the docs for `__structuredAttrs`](https://nix.dev/manual/nix/2.33/language/advanced-attributes.html#adv-attr-structuredAttrs) and there are a few mentions of `__structuredAttrs` in the manual, but I couldn’t find anything about `env = ` in `mkDerivation`. I found one example in the manual for `buildRustPackage` that uses it. Am I looking in the wrong place or is it just not documented?
