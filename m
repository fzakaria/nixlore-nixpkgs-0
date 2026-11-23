From: "sachin-sankar" <sachin-sankar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] basedpyright: 1.39.8 -> 1.40.2
Date: Mon, 23 Nov 2026 17:43:55 +0000
Message-ID: <591458.rc4669648654@nixpkgs.nixlore.dev>
In-Reply-To: <591458.rc4667398737@nixpkgs.nixlore.dev>
References: <591458@nixpkgs.nixlore.dev> <591458.rc4667398737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591458#discussion_r4669648654
X-GitHub-Login: sachin-sankar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/basedpyright/package.nix b/pkgs/by-name/ba/basedpyright/package.nix
> @@ -16,40 +20,75 @@
> [...]
> +
> +    makeWrapper ${lib.getExe nodejs} $out/bin/basedpyright \
> +      --add-flags $pkg/index.js
> +    makeWrapper ${lib.getExe nodejs} $out/bin/basedpyright-langserver \
> +      --add-flags $pkg/langserver.index.js
> +
> +    runHook postInstall
>    '';

Added the suggested code the build succeeds..
