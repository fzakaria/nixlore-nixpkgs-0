From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fooyin: 0.9.2 -> 0.11.1
Date: Fri, 03 Apr 2026 12:14:17 +0000
Message-ID: <504583.rc3032634385@nixpkgs.nixlore.dev>
In-Reply-To: <504583.patch.17c6f78468cf@nixpkgs.nixlore.dev>
References: <504583@nixpkgs.nixlore.dev> <504583.patch.17c6f78468cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504583#discussion_r3032634385
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/fooyin/package.nix b/pkgs/by-name/fo/fooyin/package.nix
> @@ -12,24 +11,27 @@
> [...]
> +  # Select bundled plugins to build. Leave empty for the default set, use none for no plugins, or use a semicolon/comma-separated list of plugin names to include or -name entries to exclude
> +  pluginSelection ? "",
>  }:
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "fooyin";
> -  version = "0.9.2";
> +  version = "0.10.2";

```suggestion
  version = "0.10.3";
```
