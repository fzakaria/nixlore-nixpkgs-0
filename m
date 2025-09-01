From: "tphanir" <tphanir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pbc: init at 1.0.0
Date: Mon, 01 Sep 2025 14:13:04 +0000
Message-ID: <439102.rc2314081454@nixpkgs.nixlore.dev>
In-Reply-To: <439102.rc2314015299@nixpkgs.nixlore.dev>
References: <439102@nixpkgs.nixlore.dev> <439102.rc2314015299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439102#discussion_r2314081454
X-GitHub-Login: tphanir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pb/pbc/package.nix b/pkgs/by-name/pb/pbc/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    LEXLIB = "-lfl";
> +    ac_cv_lib_fl_yywrap = "yes";
> +  };
> +
> +  meta = {
> +    description = "Pairing-based cryptography library by Stanford";
> +    homepage = "https://crypto.stanford.edu/pbc/";
> +    license = lib.licenses.lgpl3Only;

Yeah
