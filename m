From: "g-branden-robinson" <g-branden-robinson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: groff (musl)
Date: Sat, 16 May 2026 19:22:39 +0000
Message-ID: <480776.c4467874782@nixpkgs.nixlore.dev>
In-Reply-To: <480776@nixpkgs.nixlore.dev>
References: <480776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480776#issuecomment-4467874782
X-GitHub-Login: g-branden-robinson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commenting so as to subscribe myself to the issue.  Also, I'm the _groff_ maintainer for GNU, so if there's some way I can be of help, please let me know.

We may have already fixed this upstream and given the age of the commit, the fix would be in _groff_ 1.24.0 (28 February 2026) and the 1.24.1 release 2 weeks later.
```
commit e49b934b77a76443005f92a737dae7370b50e5f7
Author: G. Branden Robinson <g.branden.robinson@gmail.com>
Date:   Tue Jan 23 19:39:03 2024 -0600

    [libgroff]: Fix underspecified getenv() prototype.
    
    * src/libs/libgroff/getopt.c: Do it.  Seen when building groff on a
      non-glibc-based system (clang 17 complains).
```
