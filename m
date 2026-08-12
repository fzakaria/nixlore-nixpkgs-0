From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ark: init wrapper
Date: Wed, 12 Aug 2026 12:06:33 +0000
Message-ID: <471079.c5266580875@nixpkgs.nixlore.dev>
In-Reply-To: <471079@nixpkgs.nixlore.dev>
References: <471079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471079#issuecomment-5266580875
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Like I said, the existing R/rWrapper distinction is sort of confusing and I wouldn't want to double down on it without understanding why.

Not sure why this is confusing, some wrapper is needed to set the environment to provide a standalone R executable that can locate the packages installed in the nix store. Admittedly this does need a bit of a refresh, it could be bundled into a `R.withPackages ...` function similar to other language frameworks.
