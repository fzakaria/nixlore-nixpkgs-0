From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] turingplus: init at 6.2.1, opentxl: init at 11.3.7
Date: Fri, 26 Sep 2025 14:39:23 +0000
Message-ID: <446211.rc2382633067@nixpkgs.nixlore.dev>
In-Reply-To: <446211.patch.b4bd28b16031@nixpkgs.nixlore.dev>
References: <446211@nixpkgs.nixlore.dev> <446211.patch.b4bd28b16031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446211#discussion_r2382633067
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opentxl/factorial-test.nix b/pkgs/by-name/op/opentxl/factorial-test.nix
> @@ -0,0 +1,18 @@
> +{
> +  lib,
> +  runCommand,
> +  opentxl,
> +  ...

ellipses aren't needed in package recipes, `callPackage` can handle arbitrary args
