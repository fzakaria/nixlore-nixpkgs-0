From: "workflow" <workflow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vikunja-desktop: 2.3.0 -> 2.6.0
Date: Thu, 10 Sep 2026 20:45:18 +0000
Message-ID: <559323.rc3983337329@nixpkgs.nixlore.dev>
In-Reply-To: <559323.rc3983089705@nixpkgs.nixlore.dev>
References: <559323@nixpkgs.nixlore.dev> <559323.rc3983089705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559323#discussion_r3983337329
X-GitHub-Login: workflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vikunja-desktop/package.nix b/pkgs/by-name/vi/vikunja-desktop/package.nix

Looks like a leftover from `mkYarnPackage`, build works fine without it: https://github.com/NixOS/nixpkgs/pull/559323/commits/ae755bb2a3dcd15ab008d7a14034863f87aa0fb3
