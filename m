From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] immichframe: refactor into one derivation, 1.0.33.0 -> 1.0.35.0
Date: Fri, 10 Jul 2026 18:44:17 +0000
Message-ID: <540204.c4938459658@nixpkgs.nixlore.dev>
In-Reply-To: <540204@nixpkgs.nixlore.dev>
References: <540204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540204#issuecomment-4938459658
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMO, there's still a relatively clean version of this that's multiple derivations and uses makeWrapper instead. You just have to inherit all the things the update script picks up in the outer derivation like npmDeps [this way](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/ma/mattermost/package.nix#L61). At the end of the day, I'd personally go for multiple derivations here like you're suggesting and expose all the attributes for update script compatibility.
