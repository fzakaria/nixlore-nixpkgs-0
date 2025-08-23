From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flameshot: support wlr by default
Date: Sat, 23 Aug 2025 15:21:02 +0000
Message-ID: <435571.rc2296143578@nixpkgs.nixlore.dev>
In-Reply-To: <435571.rc2291352615@nixpkgs.nixlore.dev>
References: <435571@nixpkgs.nixlore.dev> <435571.rc2291352615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435571#discussion_r2296143578
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flameshot/package.nix b/pkgs/by-name/fl/flameshot/package.nix

> On v13 onwards, there shouldn't be a difference in build times for X/Wayland users.

I meant that because it's not in the cache, it has to be built locally, and it take several minutes on my machine.
