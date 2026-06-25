From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] unrar-wrapper: migrate to pyproject, enable __structuredAttrs, enable tests
Date: Thu, 25 Jun 2026 23:45:34 +0000
Message-ID: <535288.rc3478319624@nixpkgs.nixlore.dev>
In-Reply-To: <535288.patch.3cfd6122b297@nixpkgs.nixlore.dev>
References: <535288@nixpkgs.nixlore.dev> <535288.patch.3cfd6122b297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535288#discussion_r3478319624
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unrar-wrapper/package.nix b/pkgs/by-name/un/unrar-wrapper/package.nix
> @@ -17,6 +19,14 @@ python3Packages.buildPythonApplication (finalAttrs: {
>      sha256 = "sha256-HjrUif8MrbtLjRQMAPZ/Y2o43rGSDj0HHY4fZQfKz5w=";

```suggestion
tag = "unrar_wrapper-${finalAttrs.version}";
hash = "sha256-HjrUif8MrbtLjRQMAPZ/Y2o43rGSDj0HHY4fZQfKz5w=";
```
