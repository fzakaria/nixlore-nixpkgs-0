From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic: fix in combination with __structuredAttrs
Date: Sat, 26 Jul 2025 11:25:03 +0000
Message-ID: <428430.c3121647259@nixpkgs.nixlore.dev>
In-Reply-To: <428430@nixpkgs.nixlore.dev>
References: <428430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428430#issuecomment-3121647259
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

that would have the effect that `(stdenv.mkDerivation { NIX_CFLAGS_LINK = "foo"; }).overrideAttrs { NIX_CFLAGS_LINK = "bar"; })` would work in top level pkgs and fail to evaluate in pkgsStatic.
