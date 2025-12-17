From: "Gskartwii" <Gskartwii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] minimal-bootstrap: add static packages
Date: Wed, 17 Dec 2025 11:45:00 +0000
Message-ID: <459002.rc2626740114@nixpkgs.nixlore.dev>
In-Reply-To: <459002.patch.12fbd92c7ed8@nixpkgs.nixlore.dev>
References: <459002@nixpkgs.nixlore.dev> <459002.patch.12fbd92c7ed8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459002#discussion_r2626740114
X-GitHub-Login: Gskartwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gnumake/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/gnumake/default.nix
> @@ -179,26 +171,26 @@ kaem.runCommand "${pname}-${version}"
>      rm make.tar
>      cd make-${version}
>  
> -    # Patch
> -    ${lib.concatMapStringsSep "\n" (f: "patch -Np1 -i ${f}") patches}
> +      # Patch

Maybe this as well?
