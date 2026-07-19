From: "puiyq" <puiyq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flyline: init at 1.11.0
Date: Sun, 19 Jul 2026 03:56:49 +0000
Message-ID: <538842.rc3609766546@nixpkgs.nixlore.dev>
In-Reply-To: <538842.patch.34734785b751@nixpkgs.nixlore.dev>
References: <538842@nixpkgs.nixlore.dev> <538842.patch.34734785b751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538842#discussion_r3609766546
X-GitHub-Login: puiyq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flyline/package.nix b/pkgs/by-name/fl/flyline/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    "--skip=test_bash_5_0"
> +    "--skip=test_bash_5_3"
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "A Bash plugin to replace readline for a modern line editing experience";

```suggestion
    description = "Bash plugin to replace readline for a modern line editing experience";
```
