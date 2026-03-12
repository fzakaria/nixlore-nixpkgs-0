From: "aforemny" <aforemny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenvAdapters: add `overrideMkDerivationArgs`
Date: Thu, 12 Mar 2026 11:56:09 +0000
Message-ID: <496862.c4046160513@nixpkgs.nixlore.dev>
In-Reply-To: <496862@nixpkgs.nixlore.dev>
References: <496862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496862#issuecomment-4046160513
X-GitHub-Login: aforemny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thank you for picking this up! I'd love to see a followup commit which rewrites a lot of the other functions in `adapters.nix` in terms of `overrideMkDerivationArgs` to show how common this pattern is. For example, the following could be rewritten:
> 
> * `makeStaticLibraries`
> * `propagateBuildInputs`
> * `addAttrsToDerivation`
> * `keepDebugInfo`
> * `useGoldLinker`
> * `impureUseNativeOptimizations`
> * `withCFlags`

Hi @ConnorBaker, thank you for your feedback! I think that makes sense, and I would gladly follow up on that. Intuitively I am under the impression that progress here does not necessarily have to depend on that refactoring, so I've opened a follow-up pull-request https://github.com/NixOS/nixpkgs/pull/499232. I figured I make it a draft for now, as to not potentially spam reviewers. I am happy to undraft at any time!

Not perfectly sure about the expected procedure here, but I wanted to share my thoughts! Feel free to already leave some feedback there. But I will try to remember to request review from you there explicitly once I undraft!
