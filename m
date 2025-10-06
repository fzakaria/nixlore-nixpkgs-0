From: "ungeskriptet" <ungeskriptet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dumpyara: init at 1.1.0
Date: Mon, 06 Oct 2025 18:06:07 +0000
Message-ID: <443108.rc2407761648@nixpkgs.nixlore.dev>
In-Reply-To: <443108.rc2386804393@nixpkgs.nixlore.dev>
References: <443108@nixpkgs.nixlore.dev> <443108.rc2386804393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443108#discussion_r2407761648
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sebaubuntu-libs/default.nix b/pkgs/development/python-modules/sebaubuntu-libs/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  pythonImportsCheck = [ "sebaubuntu_libs" ];
> +
> +  meta = {
> +    description = "SebaUbuntu's shared libs";
> +    homepage = "https://github.com/sebaubuntu-python/sebaubuntu_libs";
> +    license = lib.licenses.asl20;
> +    platforms = lib.platforms.linux;

I don't have any darwin systems to test dumpyara on, in case something breaks.
