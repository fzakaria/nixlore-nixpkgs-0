From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] libstemmer, pystemmer, snowballstemmer: version bumps and cleanup/modernization
Date: Tue, 01 Sep 2026 09:52:52 +0000
Message-ID: <528957.c5492172456@nixpkgs.nixlore.dev>
In-Reply-To: <528957@nixpkgs.nixlore.dev>
References: <528957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528957#issuecomment-5492172456
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ambossmann This broke `python3Packages.sphinx` on staging: 

```
FAILED tests/test_search.py::test_stemmer - AssertionError: assert False
```

Reverting the two version bump commits from this PR fixes the issue.
