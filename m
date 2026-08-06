From: "bertini97" <bertini97@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jupyterlab: Broke due to application dir error
Date: Thu, 06 Aug 2026 13:48:45 +0000
Message-ID: <539027.c5205507843@nixpkgs.nixlore.dev>
In-Reply-To: <539027@nixpkgs.nixlore.dev>
References: <539027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/539027#issuecomment-5205507843
X-GitHub-Login: bertini97
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be fixed as easy as substituting `$out` for `${out}` in
https://github.com/NixOS/nixpkgs/blob/b7c2ada94fe99c15b0dbcf4d11fd7850b957a436/pkgs/development/python-modules/jupyterlab/default.nix#L80
I tried and it works.

**Edit:** this in fixed in both pull requests for the next versions of this package, so yay.
