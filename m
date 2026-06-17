From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bindery: init at 1.17.0
Date: Wed, 17 Jun 2026 20:21:07 +0000
Message-ID: <529669.rc3431195429@nixpkgs.nixlore.dev>
In-Reply-To: <529669.patch.e08ddef2cb8a@nixpkgs.nixlore.dev>
References: <529669@nixpkgs.nixlore.dev> <529669.patch.e08ddef2cb8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529669#discussion_r3431195429
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bindery/package.nix b/pkgs/by-name/bi/bindery/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +    npmHooks.npmConfigHook
> +  ];
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X=main.version=${finalAttrs.version}"
> +    "-X=main.commit=${finalAttrs.src.rev}"

```suggestion
    "-X=main.commit=${finalAttrs.src.tag}"
```
