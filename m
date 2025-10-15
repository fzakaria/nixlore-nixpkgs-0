From: "puiyq" <puiyq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Packaged sglauncher from SGDE
Date: Wed, 15 Oct 2025 15:23:17 +0000
Message-ID: <452256.rc2433008668@nixpkgs.nixlore.dev>
In-Reply-To: <452256.patch.4ab69e938117@nixpkgs.nixlore.dev>
References: <452256@nixpkgs.nixlore.dev> <452256.patch.4ab69e938117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452256#discussion_r2433008668
X-GitHub-Login: puiyq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sg/sglauncher/package.nix b/pkgs/by-name/sg/sglauncher/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +  version = "1.0";
> +  src = fetchgit {
> +    url = "https://codeberg.org/ItsZariep/SGLauncher";
> +    hash = "sha256-NEAEqH4r7GG8f41ysbmGEyiWPYrc792rTlmMBp2csmw=";
> +  };
> +
> +  nativeBuildInputs = [ pkgs.pkg-config ];
> +  buildInputs = [ pkgs.gtk3 ];

don't forget to change them (and add to the list above)
