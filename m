From: "mikatammi" <mikatammi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.botan-low: Enable testcases again
Date: Fri, 09 Jan 2026 18:16:18 +0000
Message-ID: <472498.rc2677157727@nixpkgs.nixlore.dev>
In-Reply-To: <472498.rc2677135519@nixpkgs.nixlore.dev>
References: <472498@nixpkgs.nixlore.dev> <472498.rc2677135519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472498#discussion_r2677157727
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-darwin.nix b/pkgs/development/haskell-modules/configuration-darwin.nix
> @@ -356,20 +356,6 @@ self: super:
>      network = super.network.overrideAttrs (drv: {
>        __darwinAllowLocalNetworking = true;
>      });
> -
> -    # 2025-08-04: Some RNG tests fail only on Darwin

Yes
