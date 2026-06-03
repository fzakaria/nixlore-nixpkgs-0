From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.scp: migrate to pyproject
Date: Wed, 03 Jun 2026 11:02:46 +0000
Message-ID: <527468.rc3347926763@nixpkgs.nixlore.dev>
In-Reply-To: <527468.rc3347447391@nixpkgs.nixlore.dev>
References: <527468@nixpkgs.nixlore.dev> <527468.rc3347447391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527468#discussion_r3347926763
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scp/default.nix b/pkgs/development/python-modules/scp/default.nix

This is something I've seen multiple times. If think the declaration of the test server more as a documentation purpose...weirdly.

In this case, I would prefer to have a `passthru.test` exposed that we could actually run
