From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos-{rebuild,install}: use system.nix
Date: Mon, 23 Feb 2026 19:35:14 +0000
Message-ID: <493229.rc2842702047@nixpkgs.nixlore.dev>
In-Reply-To: <493229.rc2842426771@nixpkgs.nixlore.dev>
References: <493229@nixpkgs.nixlore.dev> <493229.rc2842426771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493229#discussion_r2842702047
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py

I'm not sure what you mean. I just cherry-picked your changes, except for nixos-rebuild.sh since it's gone, and implemented system.nix in nixos-rebuild-ng. 

Feel free to push to this branch if you like. I did this PR mostly to get things going, anyway.
