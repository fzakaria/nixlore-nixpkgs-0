From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [release-26.05] mariadb_106: mark as insecure
Date: Fri, 13 Nov 2026 13:20:12 +0000
Message-ID: <587669.r5891696618@nixpkgs.nixlore.dev>
In-Reply-To: <587669@nixpkgs.nixlore.dev>
References: <587669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587669#pullrequestreview-5891696618
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Seems to be working as expected.

The only thing that comes to mind is whether we would want to allow hydra to still build it to allow users to leave that release more smoothly behind them:

https://github.com/NixOS/nixpkgs/blob/e0df0fe330fde2ed84e3b10699c4251365fa5b0a/pkgs/top-level/release.nix#L45

Building on hydra takes 44 Minutes: https://hydra.nixos.org/build/352621265

Reviewed-by: herbetom <herbetom@users.noreply.github.com>
