From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: stackage LTS 24.25 -> LTS 24.26
Date: Tue, 06 Jan 2026 09:46:55 +0000
Message-ID: <475278.c3713977241@nixpkgs.nixlore.dev>
In-Reply-To: <475278@nixpkgs.nixlore.dev>
References: <475278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475278#issuecomment-3713977241
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One annoyance is that ghc-lib and friends haven't updated to the 9.12.3 versions in Stackage LTS yet and they do not seem to build with GHC 9.12.3 as a result. Would be nice to have them with Stackage LTS 24.27, but I don't know what the timeline for that is.

> Other than that, we will have some gcc 15 fixes to do, IIRC

Indeed. I've proposed a fix for PortMidi, but haven't gotten further than that.
