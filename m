From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] tracy: 0.13.1 -> {0.14.1, 0.15.0}
Date: Tue, 01 Dec 2026 17:03:08 +0000
Message-ID: <590887.rc4757846256@nixpkgs.nixlore.dev>
In-Reply-To: <590887.patch.cc497204188e@nixpkgs.nixlore.dev>
References: <590887@nixpkgs.nixlore.dev> <590887.patch.cc497204188e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590887#discussion_r4757846256
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1813,9 +1813,9 @@ with pkgs;
>    tsm-client-withGui = callPackage ../by-name/ts/tsm-client/package.nix { enableGui = true; };
>  
>    inherit (callPackages ../by-name/tr/tracy/package-versions.nix { })
> -    tracy_0_11
> -    tracy_0_12

Shouldnt these deprecations come with their corresponding `throw`s?
