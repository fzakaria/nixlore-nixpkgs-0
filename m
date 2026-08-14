From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patchutils: enable structuredAttrs, use finalAttrs
Date: Fri, 14 Aug 2026 20:20:51 +0000
Message-ID: <552678.rc3786920973@nixpkgs.nixlore.dev>
In-Reply-To: <552678.patch.8252bf7a3ebb@nixpkgs.nixlore.dev>
References: <552678@nixpkgs.nixlore.dev> <552678.patch.8252bf7a3ebb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552678#discussion_r3786920973
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/patchutils/generic.nix b/pkgs/tools/text/patchutils/generic.nix
> @@ -10,12 +10,12 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
>    pname = "patchutils";
>    inherit version patches;
>  
>    src = fetchurl {
> -    url = "https://cyberelk.net/tim/data/patchutils/stable/${pname}-${version}.tar.xz";
> +    url = "https://cyberelk.net/tim/data/patchutils/stable/patchutils-${finalAttrs.version}.tar.xz";
>      inherit sha256;

`hash` here would be nice
