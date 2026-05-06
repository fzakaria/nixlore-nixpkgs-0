From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fuse3: {3.17.4 -> 3.18.2, modernize}
Date: Wed, 06 May 2026 08:58:26 +0000
Message-ID: <516786.rc3194166134@nixpkgs.nixlore.dev>
In-Reply-To: <516786.rc3189902784@nixpkgs.nixlore.dev>
References: <516786@nixpkgs.nixlore.dev> <516786.rc3189902784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516786#discussion_r3194166134
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/fuse/common.nix b/pkgs/os-specific/linux/fuse/common.nix
> @@ -20,22 +20,25 @@
> [...]
>    pname = "fuse";
>    inherit version;
>  
>    src = fetchFromGitHub {
>      owner = "libfuse";
>      repo = "libfuse";
> -    rev = "${pname}-${version}";
> +    tag = "${finalAttrs.pname}-${version}";

fair, fixed
