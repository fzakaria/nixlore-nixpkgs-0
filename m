From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terraform: refactor, move to pkgs/by-name
Date: Sun, 06 Sep 2026 21:26:20 +0000
Message-ID: <557625.rc3945314176@nixpkgs.nixlore.dev>
In-Reply-To: <557625.rc3912885255@nixpkgs.nixlore.dev>
References: <557625@nixpkgs.nixlore.dev> <557625.rc3912885255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557625#discussion_r3945314176
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/terraform/package.nix b/pkgs/by-name/te/terraform/package.nix
> @@ -13,93 +13,102 @@
> [...]
> -      ...
> -    }@attrs:
> -    let
> -      attrs' = removeAttrs attrs [
> -        "version"
> -        "hash"
> -        "vendorHash"
> +  package = buildGoModule rec {

I'll merge this as it aligns terraform with opentofu and I'll change both to finalattrs in another PR.
