From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wargus: 3.3.1 -> 3.3.2
Date: Fri, 23 Jan 2026 10:26:21 +0000
Message-ID: <482880.rc2720626714@nixpkgs.nixlore.dev>
In-Reply-To: <482880.patch.960f1ab1e806@nixpkgs.nixlore.dev>
References: <482880@nixpkgs.nixlore.dev> <482880.patch.960f1ab1e806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482880#discussion_r2720626714
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wargus/package.nix b/pkgs/by-name/wa/wargus/package.nix
> @@ -56,8 +56,15 @@ stdenv.mkDerivation rec {
>      owner = "wargus";
>      repo = "wargus";
>      rev = "v${version}";

Nit: we should use tag = here
