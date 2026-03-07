From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.org-publish-rss: init at 0-unstable-2026-01-09
Date: Sat, 07 Mar 2026 11:44:42 +0000
Message-ID: <496860.rc2899569405@nixpkgs.nixlore.dev>
In-Reply-To: <496860.patch.b1d35b36263f@nixpkgs.nixlore.dev>
References: <496860@nixpkgs.nixlore.dev> <496860.patch.b1d35b36263f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496860#discussion_r2899569405
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/org-publish-rss/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/org-publish-rss/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  melpaBuild,
> +  fetchFromSourcehut,
> +  unstableGitUpdater,
> +}:
> +
> +melpaBuild {
> +  pname = "org-publish-rss";
> +  version = "0-unstable-2025-09-09";


`unstableGitUpdater` [uses commit date][1] instead of author date.

[1]: https://github.com/NixOS/nixpkgs/blob/e6f89646a4d78b56737d1c4fbbdc92e1f1cb2002/pkgs/common-updater/unstable-updater.nix#L111

```suggestion
  version = "0-unstable-2026-01-09";
```
