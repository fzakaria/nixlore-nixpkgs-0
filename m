From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dumpyara: init at 1.1.0
Date: Mon, 06 Oct 2025 19:32:26 +0000
Message-ID: <443108.rc2408147686@nixpkgs.nixlore.dev>
In-Reply-To: <443108.rc2386804393@nixpkgs.nixlore.dev>
References: <443108@nixpkgs.nixlore.dev> <443108.rc2386804393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443108#discussion_r2408147686
X-GitHub-Login: UlyssesZh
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

You should be fine as long as ofborg can build `dumpyara.passthru.tests` on darwin.
