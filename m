From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: Mark most BE Linux targets unsupported
Date: Fri, 26 Dec 2025 13:21:45 +0000
Message-ID: <473938.c3692863114@nixpkgs.nixlore.dev>
In-Reply-To: <473938@nixpkgs.nixlore.dev>
References: <473938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473938#issuecomment-3692863114
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh here's a bad actor: https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/gr/gren/package.nix#L54

Note that there's also a handful of packages referencing `nodejs.meta.platforms` directly in-tree, so putting `badPlatforms` here doesn't work either: https://github.com/search?q=repo%3ANixOS%2Fnixpkgs%20nodejs.meta.platforms&type=code
