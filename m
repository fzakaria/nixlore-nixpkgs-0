From: "axelkar" <axelkar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix compiler-rt builds for Android
Date: Wed, 06 Aug 2025 18:51:05 +0000
Message-ID: <431477.c3161231744@nixpkgs.nixlore.dev>
In-Reply-To: <431477@nixpkgs.nixlore.dev>
References: <431477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431477#issuecomment-3161231744
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems to me that compared to before this PR
> 
>  * `pkgsCross.aarch64-android-prebuilt.llvmPackages.compiler-rt-libc` no longer errors
> 
>  * `pkgsCross.aarch64-android-prebuilt.llvmPackages.compiler-rt-no-libc` has the same build error

That's what I expected. I didn't find a `fixupPhase` in `llvm/common/compiler-rt.nix` and I'm not planning to use `aarch64-android-prebuilt` if this works out so I didn't bother debugging it further.
