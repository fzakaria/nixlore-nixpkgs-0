From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: fix build of packages maintained by me
Date: Mon, 11 Aug 2025 07:11:28 +0000
Message-ID: <432634.c3173514001@nixpkgs.nixlore.dev>
In-Reply-To: <432634@nixpkgs.nixlore.dev>
References: <432634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432634#issuecomment-3173514001
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would be nice to have the `name` attribute set for fetchpatch so you can roughly tell what the patch does and differentiate the patches easier when e.g. one starts failing to apply.

The contribution guidelines even *require* some kind of that: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#patches

> Regardless of how the patch is included, you must ensure its purpose is clear and obvious. This enables other maintainers to more easily determine when old patches are no longer required. Typically, you can improve clarity with carefully considered filenames, attribute names, and/or comments; these should explain the patch's intention. Additionally, it may sometimes be helpful to clarify how it resolves the issue. For example: "fix gcc14 build by adding missing include".
