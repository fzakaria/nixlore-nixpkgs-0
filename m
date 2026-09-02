From: "Ambossmann" <Ambossmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] libstemmer, pystemmer, snowballstemmer: version bumps and cleanup/modernization
Date: Wed, 02 Sep 2026 11:33:21 +0000
Message-ID: <528957.c5508867800@nixpkgs.nixlore.dev>
In-Reply-To: <528957@nixpkgs.nixlore.dev>
References: <528957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528957#issuecomment-5508867800
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Ambossmann This broke `python3Packages.sphinx` on staging:
> 
> ```
> FAILED tests/test_search.py::test_stemmer - AssertionError: assert False
> ```
> 
> Reverting the two version bump commits from this PR fixes the issue.

I have created a fix in #559102
