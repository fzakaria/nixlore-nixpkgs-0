From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Revert "python3Packages.dataset: use sqlalchemy_1_4"
Date: Wed, 07 Jan 2026 11:03:35 +0000
Message-ID: <477562.c3718355774@nixpkgs.nixlore.dev>
In-Reply-To: <477562@nixpkgs.nixlore.dev>
References: <477562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477562#issuecomment-3718355774
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The above was written purely from the by-name perspective.
> 
> Even in `pkgs/by-name`, `overrideScope` should be used instead of versioned Python packages.

I was not talking about python at all, but about the *interface* for by-name packages and whether they put stuff in `all-packages.nix` or not. This is independent of which language/ecosystem the package is built with.
