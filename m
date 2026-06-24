From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gtk-nocsd: create package and add mrbananaegg as maintainer
Date: Wed, 24 Jun 2026 16:40:09 +0000
Message-ID: <492094.rc3468743583@nixpkgs.nixlore.dev>
In-Reply-To: <492094.patch.1c578d770487@nixpkgs.nixlore.dev>
References: <492094@nixpkgs.nixlore.dev> <492094.patch.1c578d770487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492094#discussion_r3468743583
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gt/gtk-nocsd/package.nix b/pkgs/by-name/gt/gtk-nocsd/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  ];
> +  makeFlags = [
> +    "DESTDIR=$(out)"
> +    "PREFIX=" # don't prepend /usr/local to paths
> +    "NOOPT=1" # don't install /opt symlink flatpak workaround, which has no use with Nix
> +    "NODOC=1" # don't install examples for a system-wide installation using profile.d files
> +  ];
> +  meta = {

```suggestion
  ];

  makeFlags = [
    "DESTDIR=$(out)"
    "PREFIX=" # don't prepend /usr/local to paths
    "NOOPT=1" # don't install /opt symlink flatpak workaround, which has no use with Nix
    "NODOC=1" # don't install examples for a system-wide installation using profile.d files
  ];

  meta = {
```
