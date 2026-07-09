From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.majutsu: init at 0.6.0-unstable-2026-07-09
Date: Thu, 09 Jul 2026 19:05:05 +0000
Message-ID: <540007.rc3554134608@nixpkgs.nixlore.dev>
In-Reply-To: <540007.patch.23cfb4e2f481@nixpkgs.nixlore.dev>
References: <540007@nixpkgs.nixlore.dev> <540007.patch.23cfb4e2f481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540007#discussion_r3554134608
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/majutsu/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/majutsu/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  nix-update-script,
> +  magit,
> +  transient,
> +  with-editor,
> +}:
> +melpaBuild {
> +  pname = "majutsu";
> +  version = "0-unstable-2026-07-09";

```suggestion
  version = "0.6.0-unstable-2026-07-09";
```

Please also update PR title and commit message.
