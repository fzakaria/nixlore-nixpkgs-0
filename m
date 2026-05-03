From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elmPackages.elm: unpin nodejs
Date: Sun, 03 May 2026 23:40:32 +0000
Message-ID: <516267.rc3178946906@nixpkgs.nixlore.dev>
In-Reply-To: <516267.patch.0124424bcf88@nixpkgs.nixlore.dev>
References: <516267@nixpkgs.nixlore.dev> <516267.patch.0124424bcf88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516267#discussion_r3178946906
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/default.nix b/pkgs/development/compilers/elm/default.nix
> @@ -2,7 +2,7 @@
>    pkgs,
>    lib,
>    makeWrapper,
> -  nodejs ? pkgs.nodejs_20,

It seems unlikely that this ever did anything: callPackage would always provide nodejs, so it would never be null (triggering the default).
