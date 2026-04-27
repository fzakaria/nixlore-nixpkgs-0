From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.ghostel: build zig module
Date: Mon, 27 Apr 2026 17:04:56 +0000
Message-ID: <512390.rc3148970282@nixpkgs.nixlore.dev>
In-Reply-To: <512390.patch.eafb6980f9ce@nixpkgs.nixlore.dev>
References: <512390@nixpkgs.nixlore.dev> <512390.patch.eafb6980f9ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512390#discussion_r3148970282
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ghostel/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ghostel/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +      inherit (finalAttrs) src pname version;
> +      fetchAll = true;
> +      hash = "sha256-ghN/UMACgkFQQEr4nH5gbbJbt/+2bz6tL2bJpbw9mGE=";
> +    };
> +
> +    nativeBuildInputs = [ zig ];
> +
> +    EMACS_INCLUDE_DIR = "${emacs}/include";

to support __structuredAttrs

```suggestion
    env.EMACS_INCLUDE_DIR = "${emacs}/include";
```
