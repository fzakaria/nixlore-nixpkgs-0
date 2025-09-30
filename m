From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] windows: makeScope -> makeScopeWithSplicing
Date: Tue, 30 Sep 2025 17:09:20 +0000
Message-ID: <447492.c3353088412@nixpkgs.nixlore.dev>
In-Reply-To: <447492@nixpkgs.nixlore.dev>
References: <447492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447492#issuecomment-3353088412
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is the use of `__splicedPackages` just to make `buildPackages` work properly within the scope?

We have `pkgs/os-specific/cygwin/newlib-cygwin/default.nix` which uses `buildPackages`, but it doesn't need anything from the cygwin scope.
