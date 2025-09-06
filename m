From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libheif: use absolute binary path in thumbnailer file
Date: Sat, 06 Sep 2025 23:48:18 +0000
Message-ID: <427112.c3263290171@nixpkgs.nixlore.dev>
In-Reply-To: <427112@nixpkgs.nixlore.dev>
References: <427112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427112#issuecomment-3263290171
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just to be sure, is "pkgs/desktops/xfce/core/tumbler/default.nix" correct? it seems to still use libheif.out.

Looks correct to me. The derivation is looking at `share` of `libheif.out` to provide a search path for thumbnailer files, which are still in `$out`.
