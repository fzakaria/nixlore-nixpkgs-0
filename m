From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cython: add smoke test to passthru.tests
Date: Thu, 10 Dec 2026 22:59:18 +0000
Message-ID: <600512.c7603383685@nixpkgs.nixlore.dev>
In-Reply-To: <600512@nixpkgs.nixlore.dev>
References: <600512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600512#issuecomment-7603383685
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why not run this in `postCheck`? 

`doCheck = false` so `postCheck` doesn't run.

> Also, can you link to https://github.com/cython/cython/blob/3.3.2/pyproject.toml#L15-L21 in a comment?

Done.

Also rebased on `master` to pick up  #595844.
