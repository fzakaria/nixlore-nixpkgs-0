From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost192: init at 1.92.0
Date: Wed, 16 Sep 2026 10:27:46 +0000
Message-ID: <563790.r5221467108@nixpkgs.nixlore.dev>
In-Reply-To: <563790@nixpkgs.nixlore.dev>
References: <563790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563790#pullrequestreview-5221467108
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This is not building for me:
```
boost> Running phase: patchPhase
boost> applying patch /nix/store/nqcgx0yh813rr6xryx3ykxwx3xjl8zc6-cmake-paths-188.patch
boost> patching file tools/boost_install/boost-install.jam
boost> Hunk #1 succeeded at 798 (offset 4 lines).
boost> Hunk #2 succeeded at 817 (offset 4 lines).
boost> applying patch /nix/store/ahhvv0p771bzfzprb39waclrprmixnlx-5883212311535a0046031d74d1568ae173c1e35b.patch
boost> patching file boost/context/fiber_fcontext.hpp
boost> Reversed (or previously applied) patch detected!  Assume -R? [n] 
boost> Apply anyway? [n] 
boost> Skipping patch.
boost> 4 out of 4 hunks ignored -- saving rejects to file boost/context/fiber_fcontext.hpp.rej
error: Cannot build '/nix/store/zq5981jgm69xkx3jqnmhgwnwc0hhjsd8-boost-1.92.0.drv'.
```

Also, the sourceforge mirror seems fine, so we can add `"mirror://sourceforge/boost/boost_${underVersion}.tar.bz2"` back here
