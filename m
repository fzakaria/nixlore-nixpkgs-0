From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llr: init at 4.0.7b3
Date: Sat, 28 Feb 2026 00:07:32 +0000
Message-ID: <491148.rc2866702352@nixpkgs.nixlore.dev>
In-Reply-To: <491148.patch.d383e0977e78@nixpkgs.nixlore.dev>
References: <491148@nixpkgs.nixlore.dev> <491148.patch.d383e0977e78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491148#discussion_r2866702352
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/llr/package.nix b/pkgs/by-name/ll/llr/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +  buildInputs = [
> +    gmp
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace lprime.h \
> +      --replace-fail "#define _chdir		chdir" "#define _chdir(x) (0)"
> +  '';

What's this for?
