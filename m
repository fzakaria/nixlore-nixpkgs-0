From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] rosec: init at 0.0.28
Date: Wed, 19 Aug 2026 16:34:54 +0000
Message-ID: <519494.rc3814893654@nixpkgs.nixlore.dev>
In-Reply-To: <519494.patch.c2ff24dedf61@nixpkgs.nixlore.dev>
References: <519494@nixpkgs.nixlore.dev> <519494.patch.c2ff24dedf61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519494#discussion_r3814893654
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rosec/package.nix b/pkgs/by-name/ro/rosec/package.nix
> @@ -0,0 +1,118 @@
> [...]
> +        ];
> +      };
> +    };
> +
> +    __structuredAttrs = true;
> +
> +    meta = {
> +      description = "A secrets daemon implementing the freedesktop.org Secret Service API with modular backend providers";

```suggestion
      description = "Secrets daemon implementing the freedesktop.org Secret Service API with modular backend providers";
```
