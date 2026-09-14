From: "beeb" <beeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cargo-semver-checks
Date: Mon, 14 Sep 2026 11:18:11 +0000
Message-ID: <562952.c5663106357@nixpkgs.nixlore.dev>
In-Reply-To: <562952@nixpkgs.nixlore.dev>
References: <562952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/562952#issuecomment-5663106357
X-GitHub-Login: beeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On my machine (macbook pro on apple silicon) the error is a bit more explicit:
```
Output paths:
         /nix/store/44vhr2psjwwvl5q15kg2m2c9jjb97qmr-cargo-semver-checks-0.50.0
       Last 25 log lines:
       >    87       │-
       >    88     5 │ ----- stderr -----
       >    89       │-    Checking <unknown> v0.1.0 -> v0.1.0 (assume minor change)
       >    90       │-     Checked [TIME] [TOTAL] checks: [PASS] pass, 8 fail, 0 warn, [SKIP] skip
       >           6 │+error: can't create cache dir
       >    91     7 │
       >    92       │-     Summary semver requires new major version: 8 major and 0 minor checks failed
       >    93       │-    Finished [TIME] <unknown>
       >           8 │+Caused by:
       >           9 │+    Read-only file system (os error 30)
```
Not sure if this helps but here ya go
