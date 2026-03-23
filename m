From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jwt_tool: init at 2.3.0
Date: Mon, 23 Mar 2026 06:55:43 +0000
Message-ID: <502043.rc2973210722@nixpkgs.nixlore.dev>
In-Reply-To: <502043.patch.500d95ecc298@nixpkgs.nixlore.dev>
References: <502043@nixpkgs.nixlore.dev> <502043.patch.500d95ecc298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502043#discussion_r2973210722
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jw/jwt_tool/package.nix b/pkgs/by-name/jw/jwt_tool/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +    install -Dm755 jwt_tool.py $out/bin/jwt_tool
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "A toolkit for testing, tweaking and cracking JSON Web Tokens";

```suggestion
    description = "Toolkit for testing, tweaking and cracking JSON Web Tokens";
```

https://github.com/NixOS/nixpkgs/blob/master/doc/stdenv/meta.chapter.md#description-var-meta-description

> The general requirements of a description are:
> ...
> - Not start with definite ("The") or indefinite ("A"/"An") article.
