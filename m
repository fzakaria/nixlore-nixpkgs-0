From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] openblas: fix build on aarch64-linux
Date: Sat, 07 Mar 2026 12:27:58 +0000
Message-ID: <497538.rc2899611949@nixpkgs.nixlore.dev>
In-Reply-To: <497538.patch.654b6d619756@nixpkgs.nixlore.dev>
References: <497538@nixpkgs.nixlore.dev> <497538.patch.654b6d619756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497538#discussion_r2899611949
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/openblas/default.nix b/pkgs/development/libraries/science/math/openblas/default.nix

Probably actually caused by this instead in #193729

That was so long ago and no longer a problem with new gcc
