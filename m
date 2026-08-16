From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages.calc-currency: init at 0-unstable-2024-12-07
Date: Sun, 16 Aug 2026 05:08:47 +0000
Message-ID: <552840.rc3790994149@nixpkgs.nixlore.dev>
In-Reply-To: <552840.patch.7afb238d5457@nixpkgs.nixlore.dev>
References: <552840@nixpkgs.nixlore.dev> <552840.patch.7afb238d5457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552840#discussion_r3790994149
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/calc-currency/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/calc-currency/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  fetchFromGitHub,
> +  fetchpatch,
> +  gitUpdater,
> +  f,
> +}:
> +melpaBuild {
> +  pname = "calc-currency";
> +  version = "0.1";

```suggestion
  version = "0-unstable-yyyy-mm-dd";
```

Use `0` because upstream does not tag releases so `unstableGitUpdater` cannot detect existing versions.
