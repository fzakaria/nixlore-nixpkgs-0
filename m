From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] qt6.full: drop
Date: Tue, 21 Oct 2025 10:41:56 +0000
Message-ID: <454156.rc2447660499@nixpkgs.nixlore.dev>
In-Reply-To: <454156.patch.99fe7bea35ed@nixpkgs.nixlore.dev>
References: <454156@nixpkgs.nixlore.dev> <454156.patch.99fe7bea35ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454156#discussion_r2447660499
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/_cuda/fixups/nsight_systems.nix b/pkgs/development/cuda-modules/_cuda/fixups/nsight_systems.nix
> @@ -87,14 +87,14 @@ in
>    buildInputs =
>      prevAttrs.buildInputs or [ ]
>      ++ [
> -      (qt6.qtdeclarative or qt6.full)

That was very interesting code 🤔
