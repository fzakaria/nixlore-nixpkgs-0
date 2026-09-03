From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inkycap: init at v26.9.6
Date: Thu, 03 Sep 2026 14:04:55 +0000
Message-ID: <558841.rc3925356781@nixpkgs.nixlore.dev>
In-Reply-To: <558841.patch.de63d782a5b7@nixpkgs.nixlore.dev>
References: <558841@nixpkgs.nixlore.dev> <558841.patch.de63d782a5b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558841#discussion_r3925356781
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inkycap/package.nix b/pkgs/by-name/in/inkycap/package.nix
> @@ -0,0 +1,119 @@
> [...]
> +      --replace-fail '"beforeBuildCommand": "npm run build"' "" \
> +      --replace-fail '"beforeDevCommand": "npm run dev",' '"beforeDevCommand": "npm run dev"'
> +  '';
> +
> +  doCheck = false;
> +
> +  meta = {
> +    description = "personal knowledge management (PKM) tool that uses Typst markup";

I think this should start with a capital letter, also consider adding `longDescription`. You may also add `meta.changelog`.
