From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.org-publish-rss: init at 0-unstable-2026-01-09
Date: Thu, 05 Mar 2026 11:38:10 +0000
Message-ID: <496860.rc2889444854@nixpkgs.nixlore.dev>
In-Reply-To: <496860.patch.b1d35b36263f@nixpkgs.nixlore.dev>
References: <496860@nixpkgs.nixlore.dev> <496860.patch.b1d35b36263f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496860#discussion_r2889444854
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/org-publish-rss/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/org-publish-rss/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +    rev = "92aa98cb41635f7dd577295223a64ae44b80c99d";
> +    hash = "sha256-OPAyTLcYSKYqCcO6DP0yfoNYsIZzOwhZ0u9YcE4+TFU=";
> +  };
> +
> +  passthru.updateScript = unstableGitUpdater { };
> +
> +  meta = with lib; {
> +    description = " Automatically generate RSS feeds for org-publish projects";

```suggestion
    description = "Automatically generate RSS feeds for org-publish projects";
```
