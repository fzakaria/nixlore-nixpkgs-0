From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.matplot2tikz: init at 0.5.4
Date: Tue, 23 Jun 2026 22:21:21 +0000
Message-ID: <534544.rc3463297172@nixpkgs.nixlore.dev>
In-Reply-To: <534544.patch.bbdeef04bedd@nixpkgs.nixlore.dev>
References: <534544@nixpkgs.nixlore.dev> <534544.patch.bbdeef04bedd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534544#discussion_r3463297172
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/matplot2tikz/default.nix b/pkgs/development/python-modules/matplot2tikz/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  version = "0.5.4";
> +  pyproject = true;
> +  __structuredAttrs = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "ErwindeGelder";
> +    repo = "matplot2tikz";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
