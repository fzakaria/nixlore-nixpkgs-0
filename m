From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.scp: migrate to pyproject
Date: Wed, 03 Jun 2026 09:43:47 +0000
Message-ID: <527468.rc3347447391@nixpkgs.nixlore.dev>
In-Reply-To: <527468.patch.110f589c7ada@nixpkgs.nixlore.dev>
References: <527468@nixpkgs.nixlore.dev> <527468.patch.110f589c7ada@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527468#discussion_r3347447391
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scp/default.nix b/pkgs/development/python-modules/scp/default.nix

This comment is wrong, the test are include, but they to require to connect a port:
`Unable to connect to port 10022 on 127.0.0.1`
