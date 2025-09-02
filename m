From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hii: init at 1.1.5
Date: Tue, 02 Sep 2025 15:50:06 +0000
Message-ID: <439604.rc2316507458@nixpkgs.nixlore.dev>
In-Reply-To: <439604.patch.b8f97fc431dd@nixpkgs.nixlore.dev>
References: <439604@nixpkgs.nixlore.dev> <439604.patch.b8f97fc431dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439604#discussion_r2316507458
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hi/hii/package.nix b/pkgs/by-name/hi/hii/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  vendorHash = "sha256-lN/ESmpS8K0eC21F5RUbMN35I9b4uBE86CgAnhF1+VA=";
> +
> +  outputs = [ "bin" "man" "doc" "out" ];
> +
> +  postInstall = ''
> +	  install -Dm644 hii.1 $man/share/man/man1/hii.1
> +    install -Dm644 hii.5 $man/share/man/man5/hii.5
> +    install -Dm644 README.md $doc/share/doc/hii/README.md

We are sidestepping the upstream makefile, so this is necessary right?
