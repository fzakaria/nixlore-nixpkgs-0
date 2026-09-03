From: "LucaFulchir" <LucaFulchir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inkycap: init at v26.9.6
Date: Thu, 03 Sep 2026 15:41:01 +0000
Message-ID: <558841.rc3926145867@nixpkgs.nixlore.dev>
In-Reply-To: <558841.rc3925356781@nixpkgs.nixlore.dev>
References: <558841@nixpkgs.nixlore.dev> <558841.rc3925356781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558841#discussion_r3926145867
X-GitHub-Login: LucaFulchir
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

changed to uppercase, added longDescription from the website and changelog from codeberg
