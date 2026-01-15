From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: use tags instead of rev, remove unnecessary string interpolation
Date: Thu, 15 Jan 2026 22:38:33 +0000
Message-ID: <473846.c3757233025@nixpkgs.nixlore.dev>
In-Reply-To: <473846@nixpkgs.nixlore.dev>
References: <473846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473846#issuecomment-3757233025
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep. https://fzakaria.com/2025/10/29/nix-derivation-madness for more.

You can only validate FOD changes by rebuilding them with `--check`. Makes any change to a FOD builder super scary to me, because it looks like it works (due to cache.nixos.org) until someone attempts an update/rebuild. I know from personal experience.
