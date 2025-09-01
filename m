From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-25.05] treewide: pytestFlagsArray -> enabledTestPaths (trivial)
Date: Mon, 01 Sep 2025 12:54:41 +0000
Message-ID: <438727.c3242265478@nixpkgs.nixlore.dev>
In-Reply-To: <438727@nixpkgs.nixlore.dev>
References: <438727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438727#issuecomment-3242265478
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I support backporting core technology like this so that packge-by-package backports don't introduce errors or require extra knowledge in order to be correct. Other examples include the backports for @ShamrockLee's excellent `extendMkDerivation` changes, which made it possible to use the fixed-point style build helpers everywhere. Doing those backports, even though they change _in theory_ the semantics of the build helpers, actually increase the perception of stability in Nixpkgs. EDIT: this was [already pointed out](https://github.com/NixOS/nixpkgs/pull/438727#issuecomment-3240363161) and I agree entirely with that obviously. 🙂 

That being said.

This change is large enough that I found it difficult to skim though, and as I didn't review or merge https://github.com/NixOS/nixpkgs/pull/403112, I'd be starting from zero trying to understand how things have changed exactly. That makes me loathe to merge it personally, though I would definitely support the person who did do that work to achieve merge confidence.

The fact that it's targeting staging, and the next staging run for 25.05 is likely to be in late September based on [the](https://github.com/NixOS/nixpkgs/pull/418358) [last](https://github.com/NixOS/nixpkgs/pull/429274) [few](https://github.com/NixOS/nixpkgs/pull/436107), also diminishes the value in my eyes. 

I would support @ShamrockLee as the author reviewing the changes then merging based on fidelity to the original authorship.
