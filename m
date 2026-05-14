From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] subversionClient: fix Perl bindings with SWIG 4.4
Date: Thu, 14 May 2026 00:41:45 +0000
Message-ID: <517383.rc3238288730@nixpkgs.nixlore.dev>
In-Reply-To: <517383.patch.18bc687d8784@nixpkgs.nixlore.dev>
References: <517383@nixpkgs.nixlore.dev> <517383.patch.18bc687d8784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517383#discussion_r3238288730
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/subversion/default.nix b/pkgs/applications/version-management/subversion/default.nix
> @@ -98,10 +98,16 @@ let
> [...]
>        ++ extraPatches;
>  
> -      # remove vendored swig-3 files as these will shadow the swig provided
> -      # ones and result in compile errors
> +      # Remove vendored swig-3 files as these will shadow the swig provided
> +      # ones and result in compile errors. Also remove the generated Perl
> +      # wrappers from the release tarball so they are rebuilt with the same
> +      # SWIG runtime as libsvn_swig_perl.

```suggestion
      # Remove vendored swig-3 files as these will shadow the swig provided ones and result in compile errors.
      # Also remove the generated Perl wrappers from the release tarball
      # so they are rebuilt with the same SWIG runtime as libsvn_swig_perl.
```
lets increase readability
