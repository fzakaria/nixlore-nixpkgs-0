From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] moar: 1.33.0 -> 2.6.1, rename to moor, modernize
Date: Thu, 04 Sep 2025 14:28:48 +0000
Message-ID: <435670.rc2322394857@nixpkgs.nixlore.dev>
In-Reply-To: <435670.rc2292620459@nixpkgs.nixlore.dev>
References: <435670@nixpkgs.nixlore.dev> <435670.rc2292620459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435670#discussion_r2322394857
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/moor/package.nix b/pkgs/by-name/mo/moor/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  doInstallCheck = true;
> +
> +  postInstall = ''
> +    installManPage ./moor.1
> +  '';
> +
> +  passthru = {
> +    tests.cross-aarch64 = pkgsCross.aarch64-multiplatform.moor;

OK, sounds good!
