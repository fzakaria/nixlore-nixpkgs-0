From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix: fix cygwin build
Date: Wed, 03 Dec 2025 17:52:07 +0000
Message-ID: <467538.c3608079486@nixpkgs.nixlore.dev>
In-Reply-To: <467538@nixpkgs.nixlore.dev>
References: <467538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467538#issuecomment-3608079486
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Very excited about this!

@alyssais how would you like the changes to be merged (preemptively create many PRs? Split out dynamically based on what needs more review?) I am hoping that these changes can be merged soon (because I am very excited by @corngood's work!) and also backported to 25.11, because I would like to use this in Nix's own CI to make sure we don't have Cygwin regressions.

Per it being draft, there is still some cleanup to be done to the stuff (my comments below are premature, @corngood is already aware of many of those things) but @corngood was wondering about what sort of approach to PR bucketting he should use (as he cleans up and gets ready to submit non-draft PRs) and so I am relaying that question to you.
