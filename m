From: "ungeskriptet" <ungeskriptet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dumpyara: init at 1.1.0
Date: Mon, 06 Apr 2026 19:26:17 +0000
Message-ID: <443108.rc3041259043@nixpkgs.nixlore.dev>
In-Reply-To: <443108.rc2386804393@nixpkgs.nixlore.dev>
References: <443108@nixpkgs.nixlore.dev> <443108.rc2386804393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443108#discussion_r3041259043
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

I have removed the platform restriction for now.
