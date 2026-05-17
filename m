From: "cbrxyz" <cbrxyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] valgrind: 3.26.0 -> 3.27.0
Date: Sun, 17 May 2026 15:08:40 +0000
Message-ID: <512194.r4305629373@nixpkgs.nixlore.dev>
In-Reply-To: <512194@nixpkgs.nixlore.dev>
References: <512194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512194#pullrequestreview-4305629373
X-GitHub-Login: cbrxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks! Tested basic functionality and everything seems good!
```
==2522722== Memcheck, a memory error detector
==2522722== Copyright (C) 2002-2026, and GNU GPL'd, by Julian Seward et al.
==2522722== Using Valgrind-3.27.0 and LibVEX; rerun with -h for copyright info
==2522722== Command: ./a.out
==2522722==
==2522722== Invalid write of size 4
```

Reviewed-by: cbrxyz <cbrxyz@users.noreply.github.com>
