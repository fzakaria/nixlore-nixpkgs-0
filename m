From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tkey-verification: init at 1.0.0
Date: Wed, 14 Jan 2026 17:18:51 +0000
Message-ID: <479871.rc2691345432@nixpkgs.nixlore.dev>
In-Reply-To: <479871.rc2691331820@nixpkgs.nixlore.dev>
References: <479871@nixpkgs.nixlore.dev> <479871.rc2691331820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479871#discussion_r2691345432
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tk/tkey-verification/package.nix b/pkgs/by-name/tk/tkey-verification/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  meta = {
> +    description = "Vendor signing and user verification of TKey genuineness";
> +    homepage = "https://tillitis.se/app/tkey-device-verification/";
> +    downloadPage = "https://github.com/tillitis/tkey-verification/releases";
> +    license = [
> +      lib.licenses.bsd2
> +      # GPL2 binaries
> +      lib.licenses.gpl2

You are correct I will fix this
