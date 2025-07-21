From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deniseemu: init at 2.6
Date: Mon, 21 Jul 2025 03:47:09 +0000
Message-ID: <426137.rc2218130600@nixpkgs.nixlore.dev>
In-Reply-To: <426137.patch.24d285e61fad@nixpkgs.nixlore.dev>
References: <426137@nixpkgs.nixlore.dev> <426137.patch.24d285e61fad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426137#discussion_r2218130600
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deniseemu/package.nix b/pkgs/by-name/de/deniseemu/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "deniseemu";
> +  version = "2.6";
> +
> +  src = fetchFromBitbucket {
> +    owner = "piciji";
> +    repo = "denise";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
