From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.beets: allow to override passthru
Date: Tue, 02 Dec 2025 17:10:35 +0000
Message-ID: <467091.rc2582120579@nixpkgs.nixlore.dev>
In-Reply-To: <467091.rc2581569403@nixpkgs.nixlore.dev>
References: <467091@nixpkgs.nixlore.dev> <467091.rc2581569403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467091#discussion_r2582120579
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/beets/default.nix b/pkgs/development/python-modules/beets/default.nix

> `buildPythonPackage` doesn't support `finalAttrs` like in `stdenv.mkDerivation`

Yea indeed it's a real bummer!

> I'd instead introduce a `let` with all the attributes instead of the recursive one here.
> 
> The reason for doing so is that it's harder to forget about prefixing `beets.` because it will just result in an evaluation error.

That's a great idea ! Done.
