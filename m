From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] chickenPackages_4.egg2nix: set pname instead of name
Date: Wed, 04 Feb 2026 00:16:51 +0000
Message-ID: <486698.c3844500001@nixpkgs.nixlore.dev>
In-Reply-To: <486698@nixpkgs.nixlore.dev>
References: <486698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486698#issuecomment-3844500001
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like there are quite a few other calls to `eggDerivation` in nixpkgs.  A lot of them are dependencies in eggs.nix files, but should we be dealing with the ones in `pkgs/development/compilers/chicken/4/eggs.nix`?

I guess it'll require updating egg2nix itself.
