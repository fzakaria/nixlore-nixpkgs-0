From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.monad-bayes: disable tests on not x86_64-linux
Date: Mon, 14 Jul 2025 11:06:39 +0000
Message-ID: <425056.c3069022173@nixpkgs.nixlore.dev>
In-Reply-To: <425056@nixpkgs.nixlore.dev>
References: <425056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425056#issuecomment-3069022173
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> if the x86_64-darwin machines in your CI are native or emulated via Rosetta?

It seems like they use `macos-latest` runners from GitHub:

https://github.com/tweag/monad-bayes/blob/d11c7b557fbf7824c92bb34e21d81faa4d2aae30/.github/workflows/nix.yml#L30-L31

[`macos-14` (which is the same as latest) is aarch64, and the previous macos-13 and before were x86_64](https://github.com/actions/runner-images?tab=readme-ov-file#available-images). So I'd assume this to be emulated via rosetta.
