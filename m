From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] rocmPackages: 7.2.3 -> 10.1.0
Date: Wed, 14 Oct 2026 18:48:14 +0000
Message-ID: <573885.rc4274894027@nixpkgs.nixlore.dev>
In-Reply-To: <573885.patch.f9b059f43ce8@nixpkgs.nixlore.dev>
References: <573885@nixpkgs.nixlore.dev> <573885.patch.f9b059f43ce8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573885#discussion_r4274894027
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/rocmlir/default.nix b/pkgs/development/rocm-modules/rocmlir/default.nix
> @@ -53,9 +53,15 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    src = fetchFromGitHub {
>      owner = "ROCm";
> -    repo = "rocMLIR";

Represents a document-able breaking change or should be a separate package.
