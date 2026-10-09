From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sweet: init at 6.0
Date: Fri, 09 Oct 2026 23:15:45 +0000
Message-ID: <571525.rc4235322442@nixpkgs.nixlore.dev>
In-Reply-To: <571525.patch.1a4b4d026ed0@nixpkgs.nixlore.dev>
References: <571525@nixpkgs.nixlore.dev> <571525.patch.1a4b4d026ed0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571525#discussion_r4235322442
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/sweet/package.nix b/pkgs/by-name/sw/sweet/package.nix
> @@ -0,0 +1,107 @@
> [...]
> +
> +  stdenvNoCC.mkDerivation
> +  (finalAttrs: {
> +    inherit pname;
> +    version = "6.0";
> +
> +    srcs = [
> +      (fetchurl {

Wouldn't it be easier to build this from source?
