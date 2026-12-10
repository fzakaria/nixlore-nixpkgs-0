From: "duhubz" <duhubz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zzt-rust: init at 1.0.1
Date: Thu, 10 Dec 2026 01:36:44 +0000
Message-ID: <600096.rc4866284939@nixpkgs.nixlore.dev>
In-Reply-To: <600096.rc4865806150@nixpkgs.nixlore.dev>
References: <600096@nixpkgs.nixlore.dev> <600096.rc4865806150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600096#discussion_r4866284939
X-GitHub-Login: duhubz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210013644.1NecYaF_k6TEzSwRz0CnmSw8UWU35vXsGmBmBAxjHbI@z>

> diff --git a/pkgs/by-name/zz/zzt-rust/package.nix b/pkgs/by-name/zz/zzt-rust/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +
> +  postInstall = ''
> +    install -Dm644 assets/ZZT.DAT "$out/share/zzt-rust/ZZT.DAT"
> +    install -Dm644 reference/reconstruction-of-zzt/RES/DEMO.ZZT "$out/share/zzt-rust/DEMO.ZZT"
> +    install -Dm644 reference/reconstruction-of-zzt/DOC/*.HLP -t "$out/share/zzt-rust/"
> +
> +    mkdir -p "$out/share/applications"
> +    substitute packaging/linux/io.github.duhubz.zzt-rust.desktop \

Addressed
