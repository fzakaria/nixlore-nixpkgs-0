From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pynauty: init at 2.8.8.1
Date: Sun, 19 Jul 2026 22:56:32 +0000
Message-ID: <538068.rc3611512147@nixpkgs.nixlore.dev>
In-Reply-To: <538068.patch.bdb4fc76fed2@nixpkgs.nixlore.dev>
References: <538068@nixpkgs.nixlore.dev> <538068.patch.bdb4fc76fed2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538068#discussion_r3611512147
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pynauty/default.nix b/pkgs/development/python-modules/pynauty/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    "pynauty"
> +    "pynauty.nautywrap"
> +  ];
> +
> +  meta = {
> +    description = "Isomorphism testing and automorphisms of graphs";
> +    homepage = "https://github.com/pdobsan/pynauty";
> +    changelog = "https://github.com/pdobsan/pynauty/releases/tag/${version}";

```suggestion
    changelog = "https://github.com/pdobsan/pynauty/releases/tag/${finalAttrs.version}";
```
