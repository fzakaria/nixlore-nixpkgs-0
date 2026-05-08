From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeSetupHook: set meta.license
Date: Fri, 08 May 2026 07:24:42 +0000
Message-ID: <516133.c4404507236@nixpkgs.nixlore.dev>
In-Reply-To: <516133@nixpkgs.nixlore.dev>
References: <516133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516133#issuecomment-4404507236
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @jopejoe1 this repo is licensed as mit, so the code of lib and hook are inheritely mit, i believe 😅
>
> README state: _MIT license does not apply to the packages built by Nixpkgs, merely to the files in this repository (the Nix expressions, build scripts, NixOS modules, etc.)_
> 
> So i believe it applies for hook :)

For hooks made inside nixpkgs, yes, but people can still make use of this function to create hooks outside nixpkgs, in which case they would not necessarily need to be MIT.

For example, this one would be Apache-2.0: https://github.com/hyperledger-iroha/iroha/blob/fbe677b98ed309808074ec5a0a8a16de2a0c2286/flake.nix#L51-L64
