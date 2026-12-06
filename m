From: "xyven1" <xyven1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mezura: init at 3.4.0
Date: Sun, 06 Dec 2026 18:04:18 +0000
Message-ID: <587531.c7462158357@nixpkgs.nixlore.dev>
In-Reply-To: <587531@nixpkgs.nixlore.dev>
References: <587531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587531#issuecomment-7462158357
X-GitHub-Login: xyven1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hello, thanks for your contribution to nixpkgs. This looks to be LLM generated. Without proper disclosure, this goes against our [community guidelines](https://github.com/NixOS/nixpkgs/blob/e0962eb971d9d404dcc76c9d7875b366df969113/CONTRIBUTING.md#transparency).

I figured the commit being co-author by Claude was sufficient? In my mind the source of truth for LLM disclosure should be in plain idiomatic git metadata, not in the forge the code happens to be hosted on, but I'm happy to also put something in the PR description as well.

As for the maturity of the package, that seems somewhat reasonable, but since when has nixpkgs had rules for the code of packages it builds? Can you point to some concrete guidelines about that (and package maturity to be honest) so I can judge packages before opening PRs in the future?

_Edit: Double checked the disclosure policy, happy to use `Assisted-by`, instead, and will throw a notice in the PR._

_Edit2: I re-read the adding a package section, and it essentially aligned with my understanding, and I could see arguments going either way for some of the questions. Given the number of amount of releases and iteration, and my experience using the tool, it seems to be mature, useful, and unique in its features. It has a clear licence, enough stars I can imagine people using it from nixpkgs, and seems to be reasonably maintained upstream. If "vibe coded" is a concrete criteria, or is generally considered to imply a "no" to one of the other questions, then it would be nice to see that in `pkgs/README.md`._
