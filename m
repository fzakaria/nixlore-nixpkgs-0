From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/55] treewide: use cacert setup hook
Date: Mon, 16 Nov 2026 20:12:13 +0000
Message-ID: <582104.rc4590946160@nixpkgs.nixlore.dev>
In-Reply-To: <582104.patch.b1917d855005@nixpkgs.nixlore.dev>
References: <582104@nixpkgs.nixlore.dev> <582104.patch.b1917d855005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582104#discussion_r4590946160
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/shiny/default.nix b/pkgs/development/python-modules/shiny/default.nix

This package builds the same without `cacert` at all (checked via diffoscope)
