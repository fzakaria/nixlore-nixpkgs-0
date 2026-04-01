From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] various: use installFonts hook
Date: Wed, 01 Apr 2026 15:25:56 +0000
Message-ID: <500040.rc3022848884@nixpkgs.nixlore.dev>
In-Reply-To: <500040.rc3009233881@nixpkgs.nixlore.dev>
References: <500040@nixpkgs.nixlore.dev> <500040.rc3009233881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500040#discussion_r3022848884
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/dejavu-fonts/default.nix b/pkgs/data/fonts/dejavu-fonts/default.nix

Adding `installPhase = "runHook postInstall";` to this package definition fixes the error. I'm not sure this is a proper solution.
