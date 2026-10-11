From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepseek-harness: init at 0.2.0-rc.2
Date: Sun, 11 Oct 2026 00:18:44 +0000
Message-ID: <571214.rc4239695679@nixpkgs.nixlore.dev>
In-Reply-To: <571214.patch.50e07b2bb66c@nixpkgs.nixlore.dev>
References: <571214@nixpkgs.nixlore.dev> <571214.patch.50e07b2bb66c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571214#discussion_r4239695679
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deepseek-harness/package.nix b/pkgs/by-name/de/deepseek-harness/package.nix
> @@ -0,0 +1,190 @@
> [...]
> +      ];
> +    };
> +    tests = {
> +      version = testers.testVersion { package = finalAttrs.finalPackage; };
> +
> +      # Boots the web profile and verifies the server actually serves. Guards the
> +      # fragile parts: the loader's bare import() of workspace specifiers and the
> +      # --expose-internals requirement.

```suggestion
```
