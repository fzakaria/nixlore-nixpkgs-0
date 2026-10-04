From: "asiantuntija" <asiantuntija@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] goose-cli, goose-desktop: 1.49.0 -> 1.55.0
Date: Sun, 04 Oct 2026 04:48:38 +0000
Message-ID: <569940.c5976692608@nixpkgs.nixlore.dev>
In-Reply-To: <569940@nixpkgs.nixlore.dev>
References: <569940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569940#issuecomment-5976692608
X-GitHub-Login: asiantuntija
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This does not build for me, the expected hash for `goose-cli` src I get is `sha256-NoJFwEd4kNGASEo7+E/jRG192oV0hZs3PISi5hG3Q4Q=`. I wonder if either the v1.53.0 tag was force-pushed over, or if my system has a bigger problem

What you have there is right, compiling works with that hash for me too, and both binaries run. Agent actually pushed this out too soon, I didn't have a chance to run whole testing pipeline myself. I'm in a process of creating a tool for quickly building PRs and having problems running nixpkgs-review with that sha256-NoJFwEd4kNGASEo7+E/jRG192oV0hZs3PISi5hG3Q4Q= hash, the one in the PR works for the review, I assume it's some sort of caching problem on my PC. This should not be merged before I figure it out.
