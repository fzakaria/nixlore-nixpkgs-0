From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jaero: init at 1.0.4.14-unstable-2023-11-21
Date: Fri, 14 Nov 2025 05:00:11 +0000
Message-ID: <460681.rc2525746399@nixpkgs.nixlore.dev>
In-Reply-To: <460681.patch.6ca7438ba4b5@nixpkgs.nixlore.dev>
References: <460681@nixpkgs.nixlore.dev> <460681.patch.6ca7438ba4b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460681#discussion_r2525746399
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libcorrect/package.nix b/pkgs/by-name/li/libcorrect/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  '';
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  meta = {
> +    description = "C library for Convolutional codes and Reed-Solomon";
> +    homepage = "https://github.com/quiet/libcorrect";
> +    license = lib.licenses.bsd3;

anyway, must have platforms and maintainers set here too
