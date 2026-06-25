From: "Mr-Banana-Egg" <Mr-Banana-Egg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gtk-nocsd: create package and add mrbananaegg as maintainer
Date: Thu, 25 Jun 2026 11:06:26 +0000
Message-ID: <492094.rc3473887999@nixpkgs.nixlore.dev>
In-Reply-To: <492094.rc3468743583@nixpkgs.nixlore.dev>
References: <492094@nixpkgs.nixlore.dev> <492094.rc3468743583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492094#discussion_r3473887999
X-GitHub-Login: Mr-Banana-Egg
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

Thank you also fixed
