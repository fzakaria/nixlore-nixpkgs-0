From: "xhalo32" <xhalo32@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lean4: 4.30.0 -> 4.33.0
Date: Wed, 05 Aug 2026 13:08:49 +0000
Message-ID: <545312.c5192133941@nixpkgs.nixlore.dev>
In-Reply-To: <545312@nixpkgs.nixlore.dev>
References: <545312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545312#issuecomment-5192133941
X-GitHub-Login: xhalo32
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of editing `buildTargets` of proofwidgets, should we build all submodules as [I did in my PR](https://github.com/NixOS/nixpkgs/pull/538035)?

https://github.com/xhalo32/nixpkgs/blob/968ad797d946f7bab08387270a67eb2ea1b0d5d7/pkgs/development/lean-modules/proofwidgets/default.nix#L39
