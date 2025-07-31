From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages.eaf: init at 0-unstable-2025-07-26
Date: Thu, 31 Jul 2025 09:27:36 +0000
Message-ID: <426156.rc2244851244@nixpkgs.nixlore.dev>
In-Reply-To: <426156.patch.23070e248404@nixpkgs.nixlore.dev>
References: <426156@nixpkgs.nixlore.dev> <426156.patch.23070e248404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426156#discussion_r2244851244
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/eaf-pdf-viewer/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/eaf-pdf-viewer/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  passthru = {
> +    updateScript = unstableGitUpdater { };
> +    pythonDeps =
> +      ps: with ps; [
> +        packaging
> +        pymupdf
> +      ];
> +    otherDeps = [ ];

Maybe `eafPythonDeps` and `eafOtherDeps` are better names.
