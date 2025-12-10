From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: Fix cross
Date: Wed, 10 Dec 2025 13:29:14 +0000
Message-ID: <469584.c3637094900@nixpkgs.nixlore.dev>
In-Reply-To: <469584@nixpkgs.nixlore.dev>
References: <469584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469584#issuecomment-3637094900
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are you sure you don't have binfmt enabled?

Pretty sure, yes. I did not enable binfmt ever and I don't think it is by default, right?

For example `nix-build -A pkgsCross.x86_64-freebsd.postgresql` succeeds on master for me.
