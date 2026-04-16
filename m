From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] tor-browser: 15.0.8 -> 15.0.9
Date: Thu, 16 Apr 2026 03:48:40 +0000
Message-ID: <508168.c4257266883@nixpkgs.nixlore.dev>
In-Reply-To: <508168@nixpkgs.nixlore.dev>
References: <508168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508168#issuecomment-4257266883
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This update *is* on stable (25.11), and has been for several days: https://github.com/NixOS/nixpkgs/blob/nixos-25.11/pkgs/by-name/to/tor-browser/package.nix#L105

Note that unfortunately, it does take several days after merge to get PRs out to users. This is not unique to Tor Browser; it applies to every package in the package set. This is the unfortunate reality of the Nixpkgs ops system; it has to evaluate and build not just lone packages, but the *entire* package set at once. It does so every few days, and this is a process that takes some time. If you would like to get security updates quicker than that in exchange for having to build some software yourself, you are welcome to use the `nixos-25.11-small` channel.
