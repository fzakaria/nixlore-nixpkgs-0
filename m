From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mdbook-bib: init at 0.5.2
Date: Thu, 09 Apr 2026 02:56:44 +0000
Message-ID: <505562.rc3055238023@nixpkgs.nixlore.dev>
In-Reply-To: <505562.patch.0e0ba2f5410d@nixpkgs.nixlore.dev>
References: <505562@nixpkgs.nixlore.dev> <505562.patch.0e0ba2f5410d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505562#discussion_r3055238023
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/md/mdbook-bib/package.nix b/pkgs/by-name/md/mdbook-bib/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    hash = "sha256-tXzecypo5lck2o7qHkj0YNyMHneR/2wMnFjNHOQJMgw=";
> +  };
> +
> +  cargoHash = "sha256-QyP+Mw/95NvjaAkr5eoeC49nLXCE9/TMPIWahJayqBQ=";
> +  cargoDepsName = finalAttrs.pname;
> +
> +  meta = {
> +    description = "A mdBook plugin for creating a bibliography & citations in your books";

```suggestion
    description = "mdBook plugin for creating a bibliography & citations in your books";
```
