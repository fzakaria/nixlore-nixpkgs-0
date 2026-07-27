From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.metbrewer: init at 0-unstable-2025-01-03
Date: Mon, 27 Jul 2026 17:57:46 +0000
Message-ID: <536963.rc3659678910@nixpkgs.nixlore.dev>
In-Reply-To: <536963.rc3652158895@nixpkgs.nixlore.dev>
References: <536963@nixpkgs.nixlore.dev> <536963.rc3652158895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536963#discussion_r3659678910
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/metbrewer/default.nix b/pkgs/development/python-modules/metbrewer/default.nix

Some ideas to try:
1. Have you asked the upstream maintainer to add github releases to match the pypi releases?
2. Are you willing to become a maintainer for your own packages?
3. Alternately, you can add a `let` block at the top of your nixos configuration and build the package yourself (`let metbrewer = buildPythonPackage (finalAttrs: ...`)

We have a small group of scientific python package maintainers including myself and Gaetan Lepage.
