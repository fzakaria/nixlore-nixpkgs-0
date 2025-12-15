From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: remove remaining `meta = with .*lib;`
Date: Mon, 15 Dec 2025 08:50:40 +0000
Message-ID: <470830.c3654478417@nixpkgs.nixlore.dev>
In-Reply-To: <470830@nixpkgs.nixlore.dev>
References: <470830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470830#issuecomment-3654478417
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> do we need - or want - to add a linter enforcement for `meta = with .*lib;` to `nix fmt`? If so, what's the mechanism we should use?

If we had a mechanism to implement this easily, that would be great - but we don't currently, so I guess that's out of scope here.

I removed the "Closes" reference again, because issue is also about more `with lib;` patterns that are in e.g. `nixos/...`, unrelated to `meta`.
