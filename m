From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CI: Check `PR / Eval / compare (pull_request_target)` fails if the PR adds new packages
Date: Sat, 14 Mar 2026 08:08:35 +0000
Message-ID: <499751.c4059983999@nixpkgs.nixlore.dev>
In-Reply-To: <499751@nixpkgs.nixlore.dev>
References: <499751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/499751#issuecomment-4059983999
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAICT on the jobs still failing after retry, the test merge commit on github is still pointing to the old one. i don't know how to get github to recompute that.

The author force pushed https://github.com/NixOS/nixpkgs/pull/476183 which is what got it "fixed"
