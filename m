From: "gbussone" <gbussone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bootstrap GHC from source
Date: Fri, 03 Apr 2026 07:54:26 +0000
Message-ID: <503150.c4182395064@nixpkgs.nixlore.dev>
In-Reply-To: <503150@nixpkgs.nixlore.dev>
References: <503150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/503150#issuecomment-4182395064
X-GitHub-Login: gbussone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've also been looking at how to bootstrap GHC lately. I would love to get involved or be useful.

Currently, I'm trying to package the official source distribution of version X.Y (I know that it contains pre-generated files but that's a start) compiled from the official binary distribution of the same version, for every major release X.Y. I've been able to compile everything since 6.10 and I will continue trying to push the limit further. My idea is that it's useful to know which combination of packages/versions/flags/patches works for compiling GHC with GHC, before trying to compile it with another Haskell compiler. If it's interesting to anyone, I can create a repo with my findings (EDIT: it is now live [here](https://github.com/gbussone/GHC-bootstrap)).

Do you have any guess of how far we need to go to see a version of GHC compilable with another Haskell compiler?
