From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenvAdapters: add `overrideMkDerivationArgs`
Date: Thu, 05 Mar 2026 18:50:20 +0000
Message-ID: <496862.c4006996204@nixpkgs.nixlore.dev>
In-Reply-To: <496862@nixpkgs.nixlore.dev>
References: <496862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496862#issuecomment-4006996204
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for picking this up! I'd love to see a followup commit which rewrites a lot of the other functions in `adapters.nix` in terms of `overrideMkDerivationArgs` to show how common this pattern is. For example, the following could be rewritten:

- `makeStaticLibraries`
- `propagateBuildInputs`
- `addAttrsToDerivation`
- `keepDebugInfo`
- `useGoldLinker`
- `impureUseNativeOptimizations`
- `withCFlags`
