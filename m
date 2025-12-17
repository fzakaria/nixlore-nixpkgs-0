From: "Gskartwii" <Gskartwii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] minimal-bootstrap: add static packages
Date: Wed, 17 Dec 2025 11:44:08 +0000
Message-ID: <459002.rc2626737277@nixpkgs.nixlore.dev>
In-Reply-To: <459002.patch.b707bde4ea0f@nixpkgs.nixlore.dev>
References: <459002@nixpkgs.nixlore.dev> <459002.patch.b707bde4ea0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459002#discussion_r2626737277
X-GitHub-Login: Gskartwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/minimal-bootstrap/coreutils/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/coreutils/default.nix
> @@ -96,25 +89,25 @@ kaem.runCommand "${pname}-${version}"
>      rm coreutils.tar
>      cd coreutils-${version}
>  
> -    # Patch
> -    ${lib.concatMapStringsSep "\n" (f: "patch -Np0 -i ${f}") patches}
> +      # Patch

Shall we de-indent this as well?
