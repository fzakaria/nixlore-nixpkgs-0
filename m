From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support/php: fix by moving `cacert` to `propagatedBuildInputs`
Date: Thu, 31 Jul 2025 11:45:17 +0000
Message-ID: <429755.c3139641055@nixpkgs.nixlore.dev>
In-Reply-To: <429755@nixpkgs.nixlore.dev>
References: <429755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429755#issuecomment-3139641055
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps simply as:

- `propagatedNativeBuildInputs` => Made for binaries
- `propagatedBuildInputs` => Made for libraries

? If yes, then, no comment needed, that's the usual Nix way of working.
