From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {s2n-tls,aws-c-cal}: build against aws-lc
Date: Wed, 09 Dec 2026 21:01:04 +0000
Message-ID: <599961.r6269162285@nixpkgs.nixlore.dev>
In-Reply-To: <599961@nixpkgs.nixlore.dev>
References: <599961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599961#pullrequestreview-6269162285
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Built all of the immediate reverse deps: 

- [x] Every aws-c-* package
- [x] aws-cpp-sdk
- [x] aws-crt
- [x] lix
- [x] nix
- [x] hdf5_2 with rosSupport 
- [x] nixosTests.lix
- [x] nix.tests

All built/ran fine.

Reviewed-by: RossSmyth <RossSmyth@users.noreply.github.com>
