From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ceph: Build with Python 3.12
Date: Sat, 29 Nov 2025 19:17:13 +0000
Message-ID: <455889.c3591880937@nixpkgs.nixlore.dev>
In-Reply-To: <455889@nixpkgs.nixlore.dev>
References: <455889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455889#issuecomment-3591880937
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've gone ahead and marked @dotlambda's review comments as resolved because I've implemented them here after rebasing against master: https://github.com/numinit/nixpkgs/commit/f6d3953d4dc396df50929f0e5a0de34893b05bfa

I'll hold off from force-pushing this branch up to @nh2's tree until I can get the tests passing though.

@arachnist 

> This particular problem can be solved by adding another patch on ceph: [...] but after that we hit problems with ceph-mgr, which we didn't investigate further (rolled back to previous versions):

My ceph-python3.12 branch is currently here (and this is reproducible by running `nix-build -A ceph.tests`). I pulled in the latest patch you suggested and that fixed the first issue you mentioned. Trying to figure out the bcrypt issue now.
