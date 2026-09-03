From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inkycap: init at v26.9.6
Date: Thu, 03 Sep 2026 14:07:05 +0000
Message-ID: <558841.rc3925375227@nixpkgs.nixlore.dev>
In-Reply-To: <558841.patch.de63d782a5b7@nixpkgs.nixlore.dev>
References: <558841@nixpkgs.nixlore.dev> <558841.patch.de63d782a5b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558841#discussion_r3925375227
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inkycap/package.nix b/pkgs/by-name/in/inkycap/package.nix
> @@ -0,0 +1,119 @@
> [...]
> +  # MUST match TINYMIST_VERSION in scripts/download-tinymist.sh.
> +  requiredTinymistVersion = "0.15.2";
> +
> +  frontend = buildNpmPackage (finalAttrs: {
> +    pname = "inkycap-frontend";
> +    inherit version src;
> +
> +    nodejs = nodejs_26;

Unless this specifically requires node 26 I think that using `nodejs` or `nodejs_latest` may be better, not sure about this though.
