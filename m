From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lkl: enable structuredAttrs & strictDeps
Date: Sat, 21 Nov 2026 12:21:14 +0000
Message-ID: <591257.rc4652428031@nixpkgs.nixlore.dev>
In-Reply-To: <591257.patch.8873b574072e@nixpkgs.nixlore.dev>
References: <591257@nixpkgs.nixlore.dev> <591257.patch.8873b574072e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591257#discussion_r4652428031
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lk/lkl/package.nix b/pkgs/by-name/lk/lkl/package.nix
> @@ -95,7 +98,7 @@ stdenv.mkDerivation {
>    env.NIX_LDFLAGS = lib.optionalString stdenv.hostPlatform.isLoongArch64 "--no-relax";
>  
>    makeFlags = [
> -    "-C tools/lkl"
> +    "-Ctools/lkl"

I think this is a bit hard to read - maybe use `--directory=tools/lkl` instead?
