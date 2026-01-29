From: "VuiMuich" <VuiMuich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nushell, nushellPlugins: 0.109.1 -> 0.110.0, move from `pkgs/shells` to `pkgs/by-name`
Date: Thu, 29 Jan 2026 16:12:42 +0000
Message-ID: <482961.c3818679645@nixpkgs.nixlore.dev>
In-Reply-To: <482961@nixpkgs.nixlore.dev>
References: <482961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482961#issuecomment-3818679645
X-GitHub-Login: VuiMuich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For the prospective inits, we will be expected to change the file location on our respective branches? Just clarifying.

If this PR gets accepted as proposed right now, yes, you would need to move the file location to `pkgs/by-name/nu/nushell-plugin-<plugin-name>/package.nix` and add an entry in `pkgs/top-level/all-packages.nix` in the `nushellPlugins` section.

If some init PR will get merged before this present PR, I will amend it here.
