From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gephgui-wry: init at 5.4.1
Date: Sun, 04 Jan 2026 01:29:10 +0000
Message-ID: <471304.rc2659252602@nixpkgs.nixlore.dev>
In-Reply-To: <471304.patch.bd69ab7156ca@nixpkgs.nixlore.dev>
References: <471304@nixpkgs.nixlore.dev> <471304.patch.bd69ab7156ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471304#discussion_r2659252602
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gephgui-wry/package.nix b/pkgs/by-name/ge/gephgui-wry/package.nix
> @@ -0,0 +1,131 @@
> [...]
> +    pname = "gephgui";
> +    inherit version src;
> +
> +    sourceRoot = "${src.name}/gephgui-wry/gephgui";
> +
> +    npmDepsHash = "sha256-dGzmdvzKp/JHCgDf3NJb0oolgW4Y/spagzpeVpMF28w=";
> +
> +    installPhase = ''

add pre/postInstall
