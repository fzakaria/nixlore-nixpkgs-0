From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/upki: symlink upki config file in etc
Date: Thu, 27 Aug 2026 18:32:18 +0000
Message-ID: <554750.rc3874747167@nixpkgs.nixlore.dev>
In-Reply-To: <554750.rc3873643938@nixpkgs.nixlore.dev>
References: <554750@nixpkgs.nixlore.dev> <554750.rc3873643938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554750#discussion_r3874747167
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/upki.nix b/nixos/modules/programs/upki.nix
> @@ -56,9 +58,10 @@ in

Do I need to guard this (ie. use `(config.environment.etc."upki/config.toml".source or null)`)? I'm not sure the extent that users can override things.
