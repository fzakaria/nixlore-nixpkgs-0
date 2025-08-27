From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `pkgsi686Linux.uv`
Date: Wed, 27 Aug 2025 19:48:28 +0000
Message-ID: <437625.c3229542410@nixpkgs.nixlore.dev>
In-Reply-To: <437625@nixpkgs.nixlore.dev>
References: <437625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437625#issuecomment-3229542410
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quoting from [your log](https://gist.github.com/Jayman2000/f9ae3ccfcca0cd0649675fed15cb3f8a)
```
   Compiling uv v0.8.6 (/build/source/crates/uv)
warning: `uv-resolver` (lib) generated 9 warnings
rustc-LLVM ERROR: out of memory
Allocation failed
```
This indicates an OOM error (out-of-memory), which I don't think we can fix on our end directly.
Could you observe memory consumption during the build, to see if something is consuming unexpectedly high amounts of memory?
