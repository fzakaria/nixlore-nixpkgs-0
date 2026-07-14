From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] gcc: update to 14.4 and 15.3, cleanup patches on darwin
Date: Tue, 14 Jul 2026 20:37:54 +0000
Message-ID: <531338.c4973768192@nixpkgs.nixlore.dev>
In-Reply-To: <531338@nixpkgs.nixlore.dev>
References: <531338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531338#issuecomment-4973768192
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> gcc14 and gcc16 fail to build on current `staging` (for *-linux), so that makes merging this PR difficult.  The logs go like
> > options.cc:27216:2: error: #error 0Wabsolute-value does not have a Var() flag

This same error occurs on darwin, but there gcc13 and gcc15 also fail with different errors, missing symbols. Just testing if all this is fixed by the gawk revert, but if not then I'll do a bisect when I have time.
