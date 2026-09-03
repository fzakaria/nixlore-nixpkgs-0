From: "LucaFulchir" <LucaFulchir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inkycap: init at v26.9.6
Date: Thu, 03 Sep 2026 15:40:54 +0000
Message-ID: <558841.rc3926144855@nixpkgs.nixlore.dev>
In-Reply-To: <558841.rc3925273779@nixpkgs.nixlore.dev>
References: <558841@nixpkgs.nixlore.dev> <558841.rc3925273779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558841#discussion_r3926144855
X-GitHub-Login: LucaFulchir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inkycap/package.nix b/pkgs/by-name/in/inkycap/package.nix
> @@ -0,0 +1,119 @@
> [...]
> +      runHook postInstall
> +    '';
> +
> +    meta = {
> +      description = "Frontend assets for InkyCap";
> +      homepage = "http://inkycap.org/";
> +      license = lib.licenses.liliq-p-11;
> +      maintainers = [ ];

uhm... I don't have the best track as a maintainer, but I'll try.
