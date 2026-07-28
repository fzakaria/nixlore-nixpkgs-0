From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.kitty-graphics: init at 1.0.0
Date: Tue, 28 Jul 2026 20:57:39 +0000
Message-ID: <546716.rc3669135159@nixpkgs.nixlore.dev>
In-Reply-To: <546716.patch.e41b1bc5eeec@nixpkgs.nixlore.dev>
References: <546716@nixpkgs.nixlore.dev> <546716.patch.e41b1bc5eeec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546716#discussion_r3669135159
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/kitty-graphics/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/kitty-graphics/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +melpaBuild {
> +  pname = "kitty-graphics";
> +  version = "1.0.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "cashmeredev";
> +    repo = "kitty-graphics.el";
> +    rev = "v1.0.0";



```suggestion
    tag = "v${finalAttrs.version}";
```
