From: "ungeskriptet" <ungeskriptet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grooveauthor: init at 1.1.3
Date: Wed, 17 Sep 2025 05:34:42 +0000
Message-ID: <443511.rc2354350664@nixpkgs.nixlore.dev>
In-Reply-To: <443511.rc2353196702@nixpkgs.nixlore.dev>
References: <443511@nixpkgs.nixlore.dev> <443511.rc2353196702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443511#discussion_r2354350664
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grooveauthor-bin/package.nix b/pkgs/by-name/gr/grooveauthor-bin/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +  version = "1.1.3";
> +
> +  src = fetchurl {
> +    url = "https://github.com/PerryAsleep/GrooveAuthor/releases/download/v${finalAttrs.version}/GrooveAuthor-v${finalAttrs.version}-linux-x64.tar.gz";
> +    hash = "sha256-IZYtCdjVky80qBVNxicz6IiiEm/JQR72aXpJDWHuRkE=";
> +  };
> +
> +  sourceRoot = ".";

I don't see any other package in pkgs/by-name use fetchTarball for .tar.gz files. Is this really needed? fetchTarball doesn't even have the hash argument.
