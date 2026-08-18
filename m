From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages.info-variable-pitch: init at 0-unstable-2022-06-18
Date: Tue, 18 Aug 2026 00:53:02 +0000
Message-ID: <552854.rc3800069680@nixpkgs.nixlore.dev>
In-Reply-To: <552854.patch.eb2f17318c9a@nixpkgs.nixlore.dev>
References: <552854@nixpkgs.nixlore.dev> <552854.patch.eb2f17318c9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552854#discussion_r3800069680
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/info-variable-pitch/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/info-variable-pitch/package.nix
> @@ -0,0 +1,28 @@
> +{
> +  lib,
> +  melpaBuild,
> +  fetchFromGitHub,
> +  s,
> +  unstableGitUpdater,
> +}:
> +melpaBuild rec {

```suggestion
melpaBuild (finalAttrs: {
```

If you want to refer to `version`, `finalAttrs.version` is better.

Note that `rec` or `finalAttrs` are not needed if you use unstable version.
