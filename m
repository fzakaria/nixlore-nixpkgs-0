From: "octvs" <octvs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: papis
Date: Thu, 06 Nov 2025 17:28:17 +0000
Message-ID: <459203.c3498497431@nixpkgs.nixlore.dev>
In-Reply-To: <459203@nixpkgs.nixlore.dev>
References: <459203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459203#issuecomment-3498497431
X-GitHub-Login: octvs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it was resolved on upstream by https://github.com/papis/papis/commit/0e3ffff4bd1b62cdf0a9fdc7f54d6a2e2ab90082. There is not a new release of papis yet but their dependency `click` has already updated on `nixpkgs`, hence the failure. I added the commit as patch according to [pkgs/README.md], please let me know if there is a different/better way to handle this (i.e. updating to a commit newer than the fix).
