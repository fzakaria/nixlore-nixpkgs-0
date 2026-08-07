From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] gnat{13, 14, 15, 16}, gprbuild, gprbuild-boot, gnatcoll, gpr2, alire, gnatprove: fix build on aarch64-darwin
Date: Fri, 07 Aug 2026 09:40:48 +0000
Message-ID: <539937.r4828124254@nixpkgs.nixlore.dev>
In-Reply-To: <539937@nixpkgs.nixlore.dev>
References: <539937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539937#pullrequestreview-4828124254
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have the ability to test anything, but I've made a selection of suggestions from code reading. The change to `configurePlatforms` in `pkgs/development/compilers/gcc/default.nix` in particular looks likely to break a lot of builds to me.
