From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitwig-studio6: init at 6.0
Date: Thu, 02 Apr 2026 01:02:01 +0000
Message-ID: <503451.rc3025368846@nixpkgs.nixlore.dev>
In-Reply-To: <503451.r4047820894@nixpkgs.nixlore.dev>
References: <503451@nixpkgs.nixlore.dev> <503451.r4047820894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503451#discussion_r3025368846
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwig-studio6-unwrapped/package.nix b/pkgs/by-name/bi/bitwig-studio6-unwrapped/package.nix
> @@ -0,0 +1,129 @@
> [...]
> +  version = "6.0";
> +
> +  src = fetchurl {
> +    name = "bitwig-studio-${finalAttrs.version}.deb";
> +    url = "https://www.bitwig.com/dl/Bitwig%20Studio/${finalAttrs.version}/installer_linux/";
> +    hash = "sha256-jrCTgaxfeWhfKwLeKLmqTQWS7RVbVnHqJ0InCipmm8k=";
> +  };
> +

```suggestion

    strictDeps = true;

```

I think you removed this by accident.
