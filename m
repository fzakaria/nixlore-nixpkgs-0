From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shantell-sans: init at 1.011
Date: Mon, 01 Jun 2026 10:18:23 +0000
Message-ID: <526443.rc3333349384@nixpkgs.nixlore.dev>
In-Reply-To: <526443.patch.245d220928cc@nixpkgs.nixlore.dev>
References: <526443@nixpkgs.nixlore.dev> <526443.patch.245d220928cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526443#discussion_r3333349384
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shantell-sans/package.nix b/pkgs/by-name/sh/shantell-sans/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  pname = "shantell-sans";
> +  version = "1.011";
> +
> +  strictDeps = true;
> +  __structuredAttrs = true;
> +
> +  src = fetchzip {
> +    url = "https://github.com/arrowtype/shantell-sans/releases/download/${version}/Shantell_Sans_${version}.zip";

```suggestion
    url = "https://github.com/arrowtype/shantell-sans/releases/download/${version}/Shantell_Sans_${finalAttrs.version}.zip";
```
