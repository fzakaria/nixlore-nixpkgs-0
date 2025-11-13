From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grpc-health-probe: Add versionCheckHook
Date: Thu, 13 Nov 2025 03:13:04 +0000
Message-ID: <461058.rc2521103783@nixpkgs.nixlore.dev>
In-Reply-To: <461058.patch.e4bbb49db914@nixpkgs.nixlore.dev>
References: <461058@nixpkgs.nixlore.dev> <461058.patch.e4bbb49db914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461058#discussion_r2521103783
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grpc-health-probe/package.nix b/pkgs/by-name/gr/grpc-health-probe/package.nix
> @@ -2,6 +2,7 @@
>    buildGoModule,
>    lib,
>    fetchFromGitHub,
> +  versionCheckHook,
>  }:
>  
>  buildGoModule rec {

Recommend to switch to finalAttrs, otherwise version is harder to override
