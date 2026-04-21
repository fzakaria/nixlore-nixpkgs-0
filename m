From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.{ghidra-bridge,jfx-bridge,pyhidra}: drop
Date: Tue, 21 Apr 2026 18:34:41 +0000
Message-ID: <507105.r4150014550@nixpkgs.nixlore.dev>
In-Reply-To: <507105@nixpkgs.nixlore.dev>
References: <507105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507105#pullrequestreview-4150014550
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- Verified that the dropped packages are unmaintained
- Verified that for all of `python3Packages.{ghidra-bridge,jfx-bridge,pyhidra}`, `nix-build -A <package>` throws
- Verified that `nix-env -qaP -f . --show-trace` still passes

Thanks!

Reviewed-by: thunze <thunze@users.noreply.github.com>
