From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add confy-tui
Date: Sun, 19 Jul 2026 18:33:46 +0000
Message-ID: <543546.rc3611119613@nixpkgs.nixlore.dev>
In-Reply-To: <543546.patch.304f5ed0bedd@nixpkgs.nixlore.dev>
References: <543546@nixpkgs.nixlore.dev> <543546.patch.304f5ed0bedd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543546#discussion_r3611119613
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/confy-tui/package.nix b/pkgs/by-name/co/confy-tui/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  version = "3.0.0";
> +  pyproject = true;
> +  __structuredAttrs = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "phluxjr";
> +    repo = "confy";
> +    rev = "v3.0.0";

```suggestion
    rev = "v${finalAttrs.version}";
```
