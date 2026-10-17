From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] composefs: fix check with restricted listxattr
Date: Sat, 17 Oct 2026 00:15:31 +0000
Message-ID: <573977.rc4300435696@nixpkgs.nixlore.dev>
In-Reply-To: <573977.patch.9969a49144a7@nixpkgs.nixlore.dev>
References: <573977@nixpkgs.nixlore.dev> <573977.patch.9969a49144a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573977#discussion_r4300435696
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/composefs/package.nix b/pkgs/by-name/co/composefs/package.nix
> @@ -47,6 +47,11 @@ stdenv.mkDerivation (finalAttrs: {
>        url = "https://github.com/composefs/composefs/commit/b3cb176a771386081c993e29ae42e77dabe5a577.patch";
>        hash = "sha256-nzUENLM24G6NezhPywVsRzRgWmL1VZdMfZTsXNorJl8=";
>      })
> +    # tests/dumpdir: Don't exit with exception if xattr not supported
> +    (fetchpatch {
> +      url = "https://github.com/composefs/composefs/commit/5ff87511c2bacd825b00e1503bbf828a1c2e8265.patch";

This is an unmerged PR, we must vendor it to ensure that the hash does not change over time or the URL is gone.
