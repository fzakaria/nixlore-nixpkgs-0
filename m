From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] foldersync-desktop: init at 2.8.5
Date: Sun, 04 Jan 2026 18:22:38 +0000
Message-ID: <475273.rc2659841695@nixpkgs.nixlore.dev>
In-Reply-To: <475273.patch.a8b66ca4869a@nixpkgs.nixlore.dev>
References: <475273@nixpkgs.nixlore.dev> <475273.patch.a8b66ca4869a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475273#discussion_r2659841695
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/foldersync-desktop/package.nix b/pkgs/by-name/fo/foldersync-desktop/package.nix
> @@ -0,0 +1,217 @@
> [...]
> +    };
> +  };
> +
> +  src = fetchurl (
> +    sources.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}")
> +  );
> +
> +  meta = {

The meta attribute is usually placed at the very end of the file.
