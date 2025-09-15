From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: patch for issue #434096
Date: Mon, 15 Sep 2025 21:20:59 +0000
Message-ID: <442479.c3293999167@nixpkgs.nixlore.dev>
In-Reply-To: <442479@nixpkgs.nixlore.dev>
References: <442479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442479#issuecomment-3293999167
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh wow, impressive. Cursed.

Did you figure out, in...

> Nix CMake builder expands cmake `$cmakeFlags`

..., what does "cmake builder" refer to? At least in `cmake/setup-hook.sh` we sure do do the quoting. I'm suspecting we must be abusing some kind of a subshell, but even then xstrace should go into stderr?
