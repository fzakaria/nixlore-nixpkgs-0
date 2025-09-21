From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyperglot: init at 0.7.3
Date: Sun, 21 Sep 2025 00:55:13 +0000
Message-ID: <444808.rc2365885630@nixpkgs.nixlore.dev>
In-Reply-To: <444808.r3249326473@nixpkgs.nixlore.dev>
References: <444808@nixpkgs.nixlore.dev> <444808.r3249326473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444808#discussion_r2365885630
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyperglot/package.nix b/pkgs/by-name/hy/hyperglot/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  build-system = [ python3Packages.setuptools ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "A database and tools for detecting language support in fonts";
> +    homepage = "https://hyperglot.rosettatype.com";

Add `changelog = "https://github.com/rosettatype/hyperglot/blob/${version}/CHANGELOG.md";`.
