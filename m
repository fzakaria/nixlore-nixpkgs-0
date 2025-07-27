From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nixStatic
Date: Sun, 27 Jul 2025 11:53:33 +0000
Message-ID: <426410.c3124338929@nixpkgs.nixlore.dev>
In-Reply-To: <426410@nixpkgs.nixlore.dev>
References: <426410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426410#issuecomment-3124338929
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It turns out that the root cause of this issue was an upstream Nix problem. [The upstream problem has now been fixed in the latest unstable version of Nix 2.28.x.](https://github.com/NixOS/nix/pull/13559#event-18835392337) This issue will probably go away after the Nix project releases Nix 2.28.5 and Nixpkgs’s `nixVersions.nix_2_28` is updated to use Nix 2.28.5.
