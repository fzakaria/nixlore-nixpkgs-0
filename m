From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lkl: enable structuredAttrs & strictDeps
Date: Sat, 21 Nov 2026 15:10:02 +0000
Message-ID: <591257.rc4653314642@nixpkgs.nixlore.dev>
In-Reply-To: <591257.rc4652668491@nixpkgs.nixlore.dev>
References: <591257@nixpkgs.nixlore.dev> <591257.rc4652668491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591257#discussion_r4653314642
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lk/lkl/package.nix b/pkgs/by-name/lk/lkl/package.nix
> @@ -18,6 +18,9 @@ stdenv.mkDerivation {
>  
>    version = "2025-11-13";
>  
> +  strictDeps = true;

damn, i somehow scrolled over that, good catch
