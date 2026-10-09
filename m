From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sweet: init at 6.0
Date: Fri, 09 Oct 2026 23:42:15 +0000
Message-ID: <571525.rc4235438603@nixpkgs.nixlore.dev>
In-Reply-To: <571525.rc4235322442@nixpkgs.nixlore.dev>
References: <571525@nixpkgs.nixlore.dev> <571525.rc4235322442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571525#discussion_r4235438603
X-GitHub-Login: D3vil0p3r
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

I checked and it seems that building from source is just fetching the different branches of the repo. I think that the best option is directly getting referring to the Release instead of those N branches. What do you think?
