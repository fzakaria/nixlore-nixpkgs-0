From: "Vuks69" <Vuks69@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildVscode: init
Date: Mon, 12 Jan 2026 21:35:37 +0000
Message-ID: <474458.c3740583314@nixpkgs.nixlore.dev>
In-Reply-To: <474458@nixpkgs.nixlore.dev>
References: <474458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474458#issuecomment-3740583314
X-GitHub-Login: Vuks69
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm unable to debug kiro here, as I do not own a Mac and I seem unable to build the darwin package from an x86_64-linux system.
> $ NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1 nix-build -A pkgsCross.x86_64-darwin.kiro
... some traces ...
       error: infinite recursion encountered
