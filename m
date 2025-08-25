From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: migrate usages of `nix hash` to `nix-hash`
Date: Mon, 25 Aug 2025 16:22:54 +0000
Message-ID: <436570.c3220916762@nixpkgs.nixlore.dev>
In-Reply-To: <436570@nixpkgs.nixlore.dev>
References: <436570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436570#issuecomment-3220916762
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also related: #421261 and #400784. I think there were some other issues somewhere around incompatibilities between running certain Nix versions with certain Lix daemons or the other way around (maybe even newer Nix vs older Nix). So even with a pinned Lix/Nix in the shell, it would still have to talk to the daemon if any builds were made. Not sure whether that's the case for any update script, but certainly for some of the other scripts we have in-tree.
