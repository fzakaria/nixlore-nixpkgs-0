From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] djv: 2.0.8-unstable-2021-07-31 -> 3.1.1
Date: Thu, 30 Oct 2025 07:58:39 +0000
Message-ID: <455551.rc2476750296@nixpkgs.nixlore.dev>
In-Reply-To: <455551.patch.3d989ea666f0@nixpkgs.nixlore.dev>
References: <455551@nixpkgs.nixlore.dev> <455551.patch.3d989ea666f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455551#discussion_r2476750296
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/feather-tk/package.nix b/pkgs/by-name/fe/feather-tk/package.nix
> @@ -31,7 +32,6 @@ stdenv.mkDerivation (finalAttrs: {
>      owner = "darbyjohnston";
>      repo = "feather-tk";
>      tag = finalAttrs.version;
> -    fetchSubmodules = true;
>      hash = "sha256-hcV99y14o3YFUtKDLEKaR7MxBB3pBdd3sferrYvtvYw=";

This will be affected by the removal of `fetchSubmodules`.
