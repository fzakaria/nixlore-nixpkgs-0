From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gerbera: 3.0.0 -> 3.2.1
Date: Mon, 24 Aug 2026 16:47:20 +0000
Message-ID: <555878.rc3845567858@nixpkgs.nixlore.dev>
In-Reply-To: <555878.patch.7ea49f1077dc@nixpkgs.nixlore.dev>
References: <555878@nixpkgs.nixlore.dev> <555878.patch.7ea49f1077dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555878#discussion_r3845567858
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libzippp/package.nix b/pkgs/by-name/li/libzippp/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  nativeBuildInputs = [ cmake ];
> +  buildInputs = [ libzip zlib bzip2 xz zstd ];
> +
> +  meta = with lib; {
> +    description = "A C++ wrapper for libzip";
> +    homepage = "https://github.com";
> +    license = licenses.mit;

license is wrong
