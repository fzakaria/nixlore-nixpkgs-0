From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: fix cygwin build
Date: Fri, 02 Jan 2026 19:55:35 +0000
Message-ID: <476295.c3706127566@nixpkgs.nixlore.dev>
In-Reply-To: <476295@nixpkgs.nixlore.dev>
References: <476295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476295#issuecomment-3706127566
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

...I had the impression that Cygwin wasn't supported by Nixpkgs any more. And, as a maintainer for the Nixpkgs git package _and_ the maintainer for the Git package for Cygwin, I probably ought to have known that!

I don't have a Cygwin Nix environment to test with (although maybe I should fix that). It seems likely to me that a more general fix would work better -- possibly some sort of hook that runs in `stdenv` to wrap `ln` where required -- but I've no objection to this change if it's a useful quick fix.
