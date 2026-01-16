From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `pypyPackages` & `python2Packages` cannot instantiate expressions with fixed-point arguments to `buildPython*`
Date: Fri, 16 Jan 2026 15:07:36 +0000
Message-ID: <477098.c3760468399@nixpkgs.nixlore.dev>
In-Reply-To: <477098@nixpkgs.nixlore.dev>
References: <477098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/477098#issuecomment-3760468399
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Issue #379602 tracks the whole set of PRs related to `finalAttrs` and `overrideAttrs`.
> 
> As `python2/mk-python-derivation.nix` don't take the `stdenv` argument, we don't need to implement that compatibility layer.
> 
> For `pypyPackages.buildPythonPackage` to take fixed-point arguments, we need to replicate the following PRs:
> - #378566
> - #376419
> - #271387
> 
> To make `finalAttrs` usable, we could then replicate the merged PRs under the "`finalAttrs` referencing" section in the above tracking issue. Afterward, we should be good to go.
> 

I'm having a tight schedule recently and cannot port them myself.

Could someone please help port these changes to `python2/mk-python-derivation.nix`?
