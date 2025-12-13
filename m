From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlequalizer: 1.0.0 -> 1.1.0
Date: Sat, 13 Dec 2025 22:05:17 +0000
Message-ID: <461805.rc2616555973@nixpkgs.nixlore.dev>
In-Reply-To: <461805.patch.9f39cf09606e@nixpkgs.nixlore.dev>
References: <461805@nixpkgs.nixlore.dev> <461805.patch.9f39cf09606e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461805#discussion_r2616555973
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zl/zlequalizer/package.nix b/pkgs/by-name/zl/zlequalizer/package.nix
> @@ -52,6 +55,7 @@ clangStdenv.mkDerivation (finalAttrs: {
>      expat
>      fontconfig
>      freetype
> +    git

```suggestion
```
and then we should replace git with a dummy script or replace the information in the build script.
