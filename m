From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] crosstool-ng: init at 1.28.0
Date: Tue, 13 Oct 2026 15:34:24 +0000
Message-ID: <473480.rc4260696699@nixpkgs.nixlore.dev>
In-Reply-To: <473480.patch.0a8f90efb2a3@nixpkgs.nixlore.dev>
References: <473480@nixpkgs.nixlore.dev> <473480.patch.0a8f90efb2a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473480#discussion_r4260696699
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crosstool-ng/package.nix b/pkgs/by-name/cr/crosstool-ng/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +
> +  # binutils interfere with code signing on darwin
> +  dontStrip = stdenv.hostPlatform.isDarwin;
> +
> +  meta = {
> +    homepage = "https://crosstool-ng.github.io/";
> +    description = "Versatile (cross-)toolchain generator";
> +    license = lib.licenses.gpl2;

gpl2Plus or gpl2Only?
