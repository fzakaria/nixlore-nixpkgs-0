From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] treewide: remove all-packages.nix overrides of packages defined in by-name (H)
Date: Thu, 11 Dec 2025 10:38:30 +0000
Message-ID: <469776.c3641303332@nixpkgs.nixlore.dev>
In-Reply-To: <469776@nixpkgs.nixlore.dev>
References: <469776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469776#issuecomment-3641303332
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since all of these overrides are just `stdenv = gcc15Stdenv` and #440456 has landed in staging, it would be simpler to make a PR against staging that only removes the lines from `all-packages.nix`.

I'd like to keep them as they are. We'll probably have to switch to gcc16 as soon as it comes out, and this makes it easier to sed.
