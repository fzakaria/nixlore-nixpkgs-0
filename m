From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncplay: apply TLS fix patch
Date: Thu, 23 Jul 2026 13:42:41 +0000
Message-ID: <543895.rc3638566685@nixpkgs.nixlore.dev>
In-Reply-To: <543895.patch.0eb201f73bc5@nixpkgs.nixlore.dev>
References: <543895@nixpkgs.nixlore.dev> <543895.patch.0eb201f73bc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543895#discussion_r3638566685
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/syncplay/package.nix b/pkgs/by-name/sy/syncplay/package.nix
> @@ -22,6 +22,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
>  
>    patches = [
>      ./trusted_certificates.patch
> +    # https://github.com/Syncplay/syncplay/pull/775

Now that the PR is merged we can fetchpatch it.
