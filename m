From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] kdePackages.kdenlive: add darwin support
Date: Sat, 08 Aug 2026 22:03:43 +0000
Message-ID: <550592.rc3741765898@nixpkgs.nixlore.dev>
In-Reply-To: <550592.rc3741753461@nixpkgs.nixlore.dev>
References: <550592@nixpkgs.nixlore.dev> <550592.rc3741753461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550592#discussion_r3741765898
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/frameworks/knotifyconfig/default.nix b/pkgs/kde/frameworks/knotifyconfig/default.nix
> @@ -1,9 +1,12 @@
> [...]
>    mkKdeDerivation,
>    libcanberra,
> +  lib,
>  }:
>  mkKdeDerivation {
>    pname = "knotifyconfig";
>  
>    extraBuildInputs = [ libcanberra ];

I don't know if it's worth making it conditional then, given it'll already be in the closure anyway through this.
