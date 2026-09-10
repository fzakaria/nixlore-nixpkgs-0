From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cgsuite: init at 2.1.1
Date: Thu, 10 Sep 2026 23:27:01 +0000
Message-ID: <549636.rc3984388791@nixpkgs.nixlore.dev>
In-Reply-To: <549636.patch.52c36e49c27e@nixpkgs.nixlore.dev>
References: <549636@nixpkgs.nixlore.dev> <549636.patch.52c36e49c27e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549636#discussion_r3984388791
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cg/cgsuite/package.nix b/pkgs/by-name/cg/cgsuite/package.nix
> @@ -0,0 +1,187 @@
> [...]
> +  preFixup = lib.optionalString withGui ''
> +    addAutoPatchelfSearchPath ${jdk17}/lib/openjdk/lib
> +  '';
> +
> +  meta = {
> +    description = "Computer algebra system for research in combinatorial game theory";
> +    homepage = "https://www.cgsuite.org/";
> +    changelog = "https://github.com/aaron-siegel/cgsuite/releases/tag/v${version}";

```suggestion
    changelog = "https://github.com/aaron-siegel/cgsuite/releases/tag/${src.tag}";
```
