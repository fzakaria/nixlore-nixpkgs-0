From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lasuite-meet{,-frontend}: 0.14.0 -> 0.15.0; lasuite-meet: refactor; nixos/lasuite-meet: refactor; nixos/lasuite-meet: add addons settings
Date: Wed, 06 May 2026 19:57:24 +0000
Message-ID: <517396.rc3197098144@nixpkgs.nixlore.dev>
In-Reply-To: <517396@nixpkgs.nixlore.dev>
References: <517396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517396#discussion_r3197098144
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lasuite-meet/common.nix b/pkgs/by-name/la/lasuite-meet/common.nix

I think we can inherit all of that from the main package instead.

We also might want to customize descriptions for anything beyond the frontend/backend package.
