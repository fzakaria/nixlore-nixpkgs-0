From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlequalizer: init at 1.0.0
Date: Thu, 13 Nov 2025 08:02:10 +0000
Message-ID: <459902.rc2522151373@nixpkgs.nixlore.dev>
In-Reply-To: <459902.patch.77aa2ebe23f3@nixpkgs.nixlore.dev>
References: <459902@nixpkgs.nixlore.dev> <459902.patch.77aa2ebe23f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459902#discussion_r2522151373
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zl/zlequalizer/package.nix b/pkgs/by-name/zl/zlequalizer/package.nix
> @@ -0,0 +1,115 @@
> [...]
> +  buildInputs = [
> +    curl
> +    expat
> +    fontconfig
> +    freetype
> +    lv2
> +  ]
> +  ++ lib.optionals clangStdenv.isLinux [

```suggestion
  ++ lib.optionals clangStdenv.hostPlatform.isLinux [
```
