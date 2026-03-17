From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kiwix-apple: init at 3.13.0
Date: Tue, 17 Mar 2026 22:21:16 +0000
Message-ID: <500784.rc2949845990@nixpkgs.nixlore.dev>
In-Reply-To: <500784.patch.dc943556f246@nixpkgs.nixlore.dev>
References: <500784@nixpkgs.nixlore.dev> <500784.patch.dc943556f246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500784#discussion_r2949845990
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kiwix-apple/package.nix b/pkgs/by-name/ki/kiwix-apple/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    hash = "sha256-f9Un5ufiwwDiMesdw2dtnHWLM4ZtGMnFcGMuR3aIvHs=";
> +  };
> +
> +  sourceRoot = ".";
> +
> +  nativeBuildInputs = [
> +    undmg
> +    makeWrapper

```suggestion
    makeBinaryWrapper
    undmg
```
