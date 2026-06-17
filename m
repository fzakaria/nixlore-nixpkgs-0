From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zennotes-bin: init at 2.3.0
Date: Wed, 17 Jun 2026 19:42:13 +0000
Message-ID: <532419.rc3430979393@nixpkgs.nixlore.dev>
In-Reply-To: <532419.patch.85b3b9e4f7fa@nixpkgs.nixlore.dev>
References: <532419@nixpkgs.nixlore.dev> <532419.patch.85b3b9e4f7fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532419#discussion_r3430979393
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zennotes-bin/package.nix b/pkgs/by-name/ze/zennotes-bin/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +
> +  strictDeps = true;
> +  __structuredAttrs = true;
> +
> +  src = fetchurl {
> +    url = "https://github.com/ZenNotes/zennotes/releases/download/v${version}/ZenNotes-${version}-linux-x86_64.AppImage";
> +    sha256 = "sha256-IvFGK7n3KQVGETmt6hQUy+bZNTOCkfuwH8ifl4KTxxw=";
> +    name = "${pname}-${version}.AppImage";

```suggestion
    name = "${finalAttrs.pname}-${finalAttrs.version}.AppImage";
```
