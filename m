From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsLLVM.git-doc: improve eval error
Date: Fri, 26 Dec 2025 13:53:07 +0000
Message-ID: <474199.rc2648273141@nixpkgs.nixlore.dev>
In-Reply-To: <474199.patch.0ce6504c6c06@nixpkgs.nixlore.dev>
References: <474199@nixpkgs.nixlore.dev> <474199.patch.0ce6504c6c06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474199#discussion_r2648273141
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1156,13 +1156,18 @@ with pkgs;
> [...]
> -    description = "Additional documentation for Git";
> -    longDescription = ''
> -      This package contains additional documentation (HTML and text files) that
> -      is referenced in the man pages of Git.
> -    '';
> -  } gitFull.doc;
> +  git-doc =
> +    # doc attribnute is not present at least for pkgsLLVM

Typo:

```suggestion
    # doc attribute is not present at least for pkgsLLVM
```
