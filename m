From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: init at 0.0.21
Date: Thu, 16 Apr 2026 17:41:38 +0000
Message-ID: <510466.rc3095215076@nixpkgs.nixlore.dev>
In-Reply-To: <510466.patch.48c4d2d4efc3@nixpkgs.nixlore.dev>
References: <510466@nixpkgs.nixlore.dev> <510466.patch.48c4d2d4efc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510466#discussion_r3095215076
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/t3/t3code/package.nix b/pkgs/by-name/t3/t3code/package.nix
> @@ -0,0 +1,257 @@
> [...]
> +      tag = "v${finalAttrs.version}";
> +      hash = "sha256-EbkDGpQSVHopyPWnVvndp9vDoLqXGYd1hF9iy7zYKiQ=";
> +    };
> +
> +    postPatch = ''
> +      substituteInPlace apps/web/vite.config.ts \
> +        --replace-fail 'const host = process.env.HOST?.trim() || "localhost";' \
> +                      'const host = process.env.HOST?.trim() || "127.0.0.1";'

```suggestion
                       'const host = process.env.HOST?.trim() || "127.0.0.1";'
```
