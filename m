From: "gravndal" <gravndal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fish: 4.1.2 -> 4.2.0
Date: Thu, 13 Nov 2025 12:58:27 +0000
Message-ID: <460330.rc2523376416@nixpkgs.nixlore.dev>
In-Reply-To: <460330.rc2520303434@nixpkgs.nixlore.dev>
References: <460330@nixpkgs.nixlore.dev> <460330.rc2520303434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460330#discussion_r2523376416
X-GitHub-Login: gravndal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/fish/package.nix b/pkgs/by-name/fi/fish/package.nix

We're not affected by the original problem that this is supposed to fix no, but we certainly are affected by the fix as it means that files in `$out/share/fish` are no longer used, and so any changes we make to them will be silently ignored.
