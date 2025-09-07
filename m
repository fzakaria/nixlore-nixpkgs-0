From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {intel-compute-runtime{,-legacy1},intel-graphics-compiler}: drop; opencl-clang: 15.0.1 -> 21.1.0
Date: Sun, 07 Sep 2025 19:44:45 +0000
Message-ID: <440272.c3263998924@nixpkgs.nixlore.dev>
In-Reply-To: <440272@nixpkgs.nixlore.dev>
References: <440272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440272#issuecomment-3263998924
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is now the only outstanding PR that was blocking https://github.com/NixOS/nixpkgs/pull/440273. I’ve added a commit to mark it with `meta.broken` there in light of the uncertainty around the drop here. I think my patch in https://github.com/NixOS/nixpkgs/pull/440534#pullrequestreview-3193917992 would be the viable path to keep these packages around, and can drop the commit marking these packages broken from the LLVM PR if something like that is merged.
