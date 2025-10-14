From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] workflows: move eval from push to queue
Date: Tue, 14 Oct 2025 11:43:33 +0000
Message-ID: <451926.c3401382818@nixpkgs.nixlore.dev>
In-Reply-To: <451926@nixpkgs.nixlore.dev>
References: <451926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451926#issuecomment-3401382818
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Running this in my fork also shows the first two differences between Lix and Nix:
> 
> * `tests.devShellTools.nixos`
> 
> * `tests.devShellTools.unstructuredDerivationInputEnv`
> 
> 
> Both of these produce different hashes.

These will be fixed in #451929. Exactly one of these cases that can be caught with this kind of Lix/Nix comparison test - Nixpkgs was using a builtin that was not available in all implementations and thus caused reproducibility issues.
