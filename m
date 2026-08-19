From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _cuda.lib.allowUnfreeCudaPredicate: handle compound licenses
Date: Wed, 19 Aug 2026 06:30:06 +0000
Message-ID: <550208.c5338404157@nixpkgs.nixlore.dev>
In-Reply-To: <550208@nixpkgs.nixlore.dev>
References: <550208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550208#issuecomment-5338404157
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm afraid not, _cuda.lib.licenses does not contain all instantiations of cuda-related licenses (also this highlights another lossy rebase, probably coming from the cuda13 PR, which dropped the //{ url = ... } part for a TODO comment xDD)

~Probably missed those as I only checked the packages that are included in the search index.~
Edit: could not find any in tree that were not in `_cuda.lib.licenses` or `lib.licenses` please do point me to them if you find any.

> It's not, hasn't been for a long time! We've had an mkLicense primitive which enforced that a bunch of attributes must exist, we've had maybe Emily or Philip patch up the ad hoc licenses in cudaPackages to satisfy the same format, so we've definitely had a notion of a "License" type/interface, however loose, and the signature indeed was (License | [License]) -> Bool

I wish that were the case, but sadly it still is not the reality, we are still working on actually implementing that fully.
