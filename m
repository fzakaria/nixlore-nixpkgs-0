From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rocmPackages.hipblaslt: massively reduce peak disk space usage
Date: Tue, 14 Oct 2025 07:21:41 +0000
Message-ID: <451188.rc2428160398@nixpkgs.nixlore.dev>
In-Reply-To: <451188.patch.bfd0d13dc984@nixpkgs.nixlore.dev>
References: <451188@nixpkgs.nixlore.dev> <451188.patch.bfd0d13dc984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451188#discussion_r2428160398
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/hipblaslt/default.nix b/pkgs/development/rocm-modules/6/hipblaslt/default.nix
> @@ -1,6 +1,7 @@
>  {
>    lib,
>    stdenv,
> +  fetchpatch,

fetchpatch seems unused
