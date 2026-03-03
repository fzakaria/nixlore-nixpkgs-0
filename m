From: "chillcicada" <chillcicada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] magi: init at 0.9.0
Date: Tue, 03 Mar 2026 03:58:09 +0000
Message-ID: <496017.rc2875938419@nixpkgs.nixlore.dev>
In-Reply-To: <496017.patch.22edb159e7ac@nixpkgs.nixlore.dev>
References: <496017@nixpkgs.nixlore.dev> <496017.patch.22edb159e7ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496017#discussion_r2875938419
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/magi/package.nix b/pkgs/by-name/ma/magi/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "magi";
> +  version = "0.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "anddani";
> +    repo = "magi";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
