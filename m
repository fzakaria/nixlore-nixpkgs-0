From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.hist: 2.9.1 -> 2.9.2
Date: Fri, 16 Jan 2026 22:05:53 +0000
Message-ID: <480798.rc2700123250@nixpkgs.nixlore.dev>
In-Reply-To: <480798.patch.d61b8887417d@nixpkgs.nixlore.dev>
References: <480798@nixpkgs.nixlore.dev> <480798.patch.d61b8887417d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480798#discussion_r2700123250
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hist/default.nix b/pkgs/development/python-modules/hist/default.nix
> @@ -11,14 +11,14 @@
> [...]
>    src = fetchPypi {
> -    inherit pname version;
> -    hash = "sha256-kjxztsTVEicXXMgnk3vKl5Fgv+gxygmZJmUPcPabW2s=";
> +    inherit (finalAttrs) pname version;
> +    hash = "sha256-Z7+A4Vuxq5n4nM9liO+jV9FoJtaRBDtyYWXHgzSpBns=";
>    };
>  
>    buildInputs = [

```suggestion
  build-system = [
```
