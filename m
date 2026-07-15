From: "Triforcey" <Triforcey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: swift
Date: Wed, 15 Jul 2026 02:19:38 +0000
Message-ID: <540320.c4976218359@nixpkgs.nixlore.dev>
In-Reply-To: <540320@nixpkgs.nixlore.dev>
References: <540320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540320#issuecomment-4976218359
X-GitHub-Login: Triforcey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PR #542332 is to resolve the root cause of using a flag unsupported on the older bundled clang swift uses to compile.

> Is it possible to set useSwift = false by default for swift-corelibs-libdispatch in the deadbeef [buildInputs](https://github.com/NixOS/nixpkgs/blob/18b9261cb3294b6d2a06d03f96872827b8fe2698/pkgs/by-name/de/deadbeef/package.nix#L80)?

Maybe worth doing that also? I imagine it would be opened as its own issue.
