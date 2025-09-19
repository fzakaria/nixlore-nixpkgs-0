From: "MisileLab" <MisileLab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxml2: 2.14.5 -> 2.15.0
Date: Fri, 19 Sep 2025 00:21:31 +0000
Message-ID: <443290.c3310076205@nixpkgs.nixlore.dev>
In-Reply-To: <443290@nixpkgs.nixlore.dev>
References: <443290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443290#issuecomment-3310076205
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It looks like the build hasn’t been updated for changes in the changelog, e.g.
> 
> > The Python bindings are disabled by default now. Building the bindings also requires Doxygen.
> 
> > The Python bindings and support for Schematron validation are planned to be removed in the 2.16 release.
> 
> but the Python bindings are still on by default in this package and `doxygen` is not a dependency, so they’ll presumably fail to compile.
> 
> Additionally, the build immediately fails due to outdated patches. I encourage you to read the changelog and try and build the package for major version bumps like these before opening PRs.

Sorry, I only saw the default.nix file, and I thought common.nix won't have much information.
