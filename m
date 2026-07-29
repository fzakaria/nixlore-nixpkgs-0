From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cyclone: unstable-2023-09-12->0.9.3
Date: Wed, 29 Jul 2026 07:50:02 +0000
Message-ID: <546899.rc3672082994@nixpkgs.nixlore.dev>
In-Reply-To: <546899.patch.48b312ef86f6@nixpkgs.nixlore.dev>
References: <546899@nixpkgs.nixlore.dev> <546899.patch.48b312ef86f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546899#discussion_r3672082994
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cy/cyclone/package.nix b/pkgs/by-name/cy/cyclone/package.nix
> @@ -5,15 +5,15 @@
>    puredata,
>  }:
>  
> -stdenv.mkDerivation {
> +stdenv.mkDerivation (finalAttrs: {
>    pname = "cyclone";
> -  version = "unstable-2023-09-12";
> +  version = "0.9.3";

[0.9.4](https://github.com/porres/pd-cyclone/releases/tag/cyclone_0.9.4) is out, can we bump straight to the latest?
