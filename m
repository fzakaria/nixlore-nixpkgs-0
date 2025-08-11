From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] multimidicast: init at 1.4
Date: Mon, 11 Aug 2025 15:17:21 +0000
Message-ID: <432556.rc2267102165@nixpkgs.nixlore.dev>
In-Reply-To: <432556.patch.f440d9988c05@nixpkgs.nixlore.dev>
References: <432556@nixpkgs.nixlore.dev> <432556.patch.f440d9988c05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432556#discussion_r2267102165
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/multimidicast/package.nix b/pkgs/by-name/mu/multimidicast/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  name = "multimidicast";
> +  version = "1.4";
> +
> +  src = fetchzip {
> +    url = "https://llg.cubic.org/tools/multimidicast/multimidicast-${finalAttrs.version}.tar.gz";
> +    hash = "sha256-fuZKl9C5kr4bodVz+QsYbSTmWmsWNTiFU2eeYR9hw6Y=";
> +  };
> +

```suggestion

  strictDeps = true;

```
