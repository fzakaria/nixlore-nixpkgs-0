From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bulletty: 0.2.2 -> 0.3.0
Date: Wed, 02 Sep 2026 10:54:02 +0000
Message-ID: <552508.rc3913339982@nixpkgs.nixlore.dev>
In-Reply-To: <552508.patch.2936198fcc14@nixpkgs.nixlore.dev>
References: <552508@nixpkgs.nixlore.dev> <552508.patch.2936198fcc14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552508#discussion_r3913339982
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/bulletty/package.nix b/pkgs/by-name/bu/bulletty/package.nix

nit: could you move `cacert` to after `rustPlatform`? This doesn't appear to be sorted anyway, but usually we keep `lib` on top, and in this case `rustPlatform` too.
