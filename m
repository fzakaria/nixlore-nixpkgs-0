From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lazymake: init at 0.4.1
Date: Fri, 12 Jun 2026 06:59:05 +0000
Message-ID: <520735.rc3401330854@nixpkgs.nixlore.dev>
In-Reply-To: <520735.patch.042e1bf0afbc@nixpkgs.nixlore.dev>
References: <520735@nixpkgs.nixlore.dev> <520735.patch.042e1bf0afbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520735#discussion_r3401330854
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lazymake/package.nix b/pkgs/by-name/la/lazymake/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "TUI for Makefiles with interactive target selection, dependency visualization, and command safety analysis";
> +    homepage = "https://github.com/rshelekhov/lazymake";
> +    changelog = "https://github.com/rshelekhov/lazymake/blob/${finalAttrs.src.rev}/CHANGELOG.md";

```suggestion
    changelog = "https://github.com/rshelekhov/lazymake/blob/${finalAttrs.src.tag}/CHANGELOG.md";
```
Typo, I presume?
