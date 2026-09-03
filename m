From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inkycap: init at v26.9.6
Date: Thu, 03 Sep 2026 13:54:35 +0000
Message-ID: <558841.rc3925269444@nixpkgs.nixlore.dev>
In-Reply-To: <558841.patch.de63d782a5b7@nixpkgs.nixlore.dev>
References: <558841@nixpkgs.nixlore.dev> <558841.patch.de63d782a5b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558841#discussion_r3925269444
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inkycap/package.nix b/pkgs/by-name/in/inkycap/package.nix
> @@ -0,0 +1,119 @@
> [...]
> +
> +  doCheck = false;
> +
> +  meta = {
> +    description = "personal knowledge management (PKM) tool that uses Typst markup";
> +    homepage = "http://inkycap.org/";
> +    license = lib.licenses.liliq-p-11;
> +    maintainers = [ ];

Same as above.
