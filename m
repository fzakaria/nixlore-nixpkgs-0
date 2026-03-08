From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yafu: init at 3.0
Date: Sun, 08 Mar 2026 02:12:18 +0000
Message-ID: <463065.rc2901129488@nixpkgs.nixlore.dev>
In-Reply-To: <463065.patch.5020bee449be@nixpkgs.nixlore.dev>
References: <463065@nixpkgs.nixlore.dev> <463065.patch.5020bee449be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463065#discussion_r2901129488
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yafu/package.nix b/pkgs/by-name/ya/yafu/package.nix
> @@ -0,0 +1,150 @@
> [...]
> +    owner = "bbuhrow";
> +    repo = "yafu";
> +    rev = "ada8bf3b43a684d6217891f593fd7c6f5e61982d";
> +    hash = "sha256-w6BhDNQu5GxOwFRqHXBEsXN1UwaMfeAVvLeRfy4QndE=";
> +  };
> +
> +  nativeBuildInputs = [
> +    makeWrapper

```suggestion
    makeBinaryWrapper
```
