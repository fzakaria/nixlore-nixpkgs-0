From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rassumfrassum: init at 0.3.3
Date: Sun, 14 Dec 2025 17:09:35 +0000
Message-ID: <470255.rc2617331500@nixpkgs.nixlore.dev>
In-Reply-To: <470255.patch.e84c95f6240d@nixpkgs.nixlore.dev>
References: <470255@nixpkgs.nixlore.dev> <470255.patch.e84c95f6240d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470255#discussion_r2617331500
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rassumfrassum/package.nix b/pkgs/by-name/ra/rassumfrassum/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  build-system = [ python3Packages.setuptools ];
> +
> +  meta = {
> +    description = "Connect an LSP client to multiple LSP servers";
> +    homepage = "https://github.com/joaotavora/rassumfrassum";
> +    changelog = "https://github.com/joaotavora/rassumfrassum/releases/tag/v${version}";
> +    license = lib.licenses.gpl3;

license should either be gpl3Plus or gpl3Only as `gpl3` is now discouraged. From here: https://github.com/joaotavora/rassumfrassum/blob/master/pyproject.toml#L20 , it seems like it should be `gpl3Plus`

https://github.com/NixOS/nixpkgs/blob/master/doc/stdenv/meta.chapter.md#license-var-meta-license
