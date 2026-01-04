From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.pydantic: build offline documentation
Date: Sun, 04 Jan 2026 22:08:53 +0000
Message-ID: <448269.rc2659961725@nixpkgs.nixlore.dev>
In-Reply-To: <448269.patch.e18f10b09253@nixpkgs.nixlore.dev>
References: <448269@nixpkgs.nixlore.dev> <448269.patch.e18f10b09253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448269#discussion_r2659961725
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydantic/default.nix b/pkgs/development/python-modules/pydantic/default.nix
> @@ -84,6 +103,71 @@ buildPythonPackage rec {
> [...]
> +        tomli
> +      ];
> +
> +      #  * Patch-out LLM plugin for mkdocs which is not packaged in nixpkgs.
> +      #  * Patch-out social plugin that tries to download fonts from goodle.
> +      #  * Patch upstream build system to get "pydantic-settings" documentation
> +      #    from the source of another package, and not from github.
> +      patchPhase = ''

```suggestion
      postPatch = ''
```
