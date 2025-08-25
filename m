From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: migrate usages of `nix hash` to `nix-hash`
Date: Mon, 25 Aug 2025 16:16:32 +0000
Message-ID: <436570.c3220896688@nixpkgs.nixlore.dev>
In-Reply-To: <436570@nixpkgs.nixlore.dev>
References: <436570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436570#issuecomment-3220896688
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can't make an update script independent of the "host nix", though: It determines how the nix-shell shebang behaves etc. (also see #425551). So we can't dodge the issue of which implementations in which versions we support or not.
