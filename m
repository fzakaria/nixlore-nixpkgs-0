From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kener,nixos/kener: init at 4.1.2, init module
Date: Wed, 05 Aug 2026 12:59:36 +0000
Message-ID: <549506.rc3720740999@nixpkgs.nixlore.dev>
In-Reply-To: <549506.patch.dd959a04269a@nixpkgs.nixlore.dev>
References: <549506@nixpkgs.nixlore.dev> <549506.patch.dd959a04269a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549506#discussion_r3720740999
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/kener/package.nix b/pkgs/by-name/ke/kener/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Modern, open-source status page application built with Node.js";
> +    homepage = "https://kener.ing";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ albertlarsan68 ];
> +  };

```suggestion
  meta = {
    description = "Modern, open-source status page application built with Node.js";
    homepage = "https://kener.ing";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ albertlarsan68 ];
    mainProgram = "kener-server";
  };
```
