From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {libtsm, kmscon}: version bumps
Date: Mon, 29 Dec 2025 14:52:19 +0000
Message-ID: <467831.rc2651142822@nixpkgs.nixlore.dev>
In-Reply-To: <467831.patch.1985024b9e30@nixpkgs.nixlore.dev>
References: <467831@nixpkgs.nixlore.dev> <467831.patch.1985024b9e30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467831#discussion_r2651142822
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libtsm/package.nix b/pkgs/by-name/li/libtsm/package.nix
> @@ -3,25 +3,31 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "Aetf";
>      repo = "libtsm";
> -    rev = "69922bde02c7af83b4d48a414cc6036af7388626";
> -    sha256 = "sha256-Rug3OWSbbiIivItULPNNptClIZ/PrXdQeUypAAxrUY8=";
> +    tag = "v${finalAttrs.version}";
> +    sha256 = "sha256-xAMQOACyXfh3HhsX44mzGBsR6vqjv0uTRwc5ePfPPls=";

sha256 -> hash
