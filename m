From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitwig-studio6: init at 6.0
Date: Wed, 25 Mar 2026 18:26:03 +0000
Message-ID: <503451.rc2990188028@nixpkgs.nixlore.dev>
In-Reply-To: <503451@nixpkgs.nixlore.dev>
References: <503451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503451#discussion_r2990188028
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwig-studio6-unwrapped/package.nix b/pkgs/by-name/bi/bitwig-studio6-unwrapped/package.nix
> @@ -0,0 +1,145 @@
> [...]
> +    name = "bitwig-studio-${finalAttrs.version}.deb";
> +    url = "https://www.bitwig.com/dl/Bitwig%20Studio/${finalAttrs.version}/installer_linux/";
> +    hash = "sha256-jrCTgaxfeWhfKwLeKLmqTQWS7RVbVnHqJ0InCipmm8k=";
> +  };
> +
> +  nativeBuildInputs = [
> +    dpkg
> +    makeWrapper

```suggestion
    makeBinaryWrapper
```
