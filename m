From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.libllvm: clean up rebuild avoidance
Date: Mon, 12 Jan 2026 16:17:20 +0000
Message-ID: <479122.c3739375317@nixpkgs.nixlore.dev>
In-Reply-To: <479122@nixpkgs.nixlore.dev>
References: <479122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479122#issuecomment-3739375317
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn’t seem like a problem to me, it’s just a clean‐up. Technically dropping this for `x86_64-darwin` hasn’t been tested, but the CoreFoundation framework difference that made it necessary in the first place hasn’t been a thing for years, so I feel confident just merging this into `staging` and letting the `stdenv` job flag up any very unlikely issue.
