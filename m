From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] requireFile: don't perform Bash expansion
Date: Sat, 11 Apr 2026 15:14:47 +0000
Message-ID: <508672.rc3068197355@nixpkgs.nixlore.dev>
In-Reply-To: <508672.rc3067310449@nixpkgs.nixlore.dev>
References: <508672@nixpkgs.nixlore.dev> <508672.rc3067310449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508672#discussion_r3068197355
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/silverfort-client/package.nix b/pkgs/by-name/si/silverfort-client/package.nix
> @@ -19,7 +19,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>      message = ''
>        Due to the commercial license of Silverfort, Nix is unable to download
>        Silverfort automatically. Please download ${name} manually and add it
> -      to the Nix store using \`nix-prefetch-url file:///\$PWD/${name}\`.
> +      to the Nix store using \`nix-prefetch-url file:///$PWD/${name}\`.

...should have spotted that. Thank you!
