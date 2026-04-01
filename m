From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitwig-studio6: init at 6.0
Date: Wed, 01 Apr 2026 05:49:55 +0000
Message-ID: <503451.rc3019912256@nixpkgs.nixlore.dev>
In-Reply-To: <503451.patch.655e3354167d@nixpkgs.nixlore.dev>
References: <503451@nixpkgs.nixlore.dev> <503451.patch.655e3354167d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503451#discussion_r3019912256
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwig-studio6/package.nix b/pkgs/by-name/bi/bitwig-studio6/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +        rm -rf "$TMPDIR"
> +      '';
> +    in
> +    ''
> +      runHook preInstall
> +
> +      install -D "${wrapper}" "$out/bin/bitwig-studio"

```suggestion
      install -D ${wrapper} "$out/bin/bitwig-studio"
```

This is part of a Nix expression which is guaranteed to expand so no need to quote.
