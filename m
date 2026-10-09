From: "britter" <britter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openjdk/generic.nix: Refactor
Date: Fri, 09 Oct 2026 13:54:01 +0000
Message-ID: <568738.rc4230867215@nixpkgs.nixlore.dev>
In-Reply-To: <568738.patch.a35a1b81b920@nixpkgs.nixlore.dev>
References: <568738@nixpkgs.nixlore.dev> <568738.patch.a35a1b81b920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568738#discussion_r4230867215
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/patches.nix b/pkgs/development/compilers/openjdk/patches.nix
> @@ -0,0 +1,140 @@
> +fetchurl: fetchpatch:

❓ why two parameters instead of an attrSet?
