From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages.eaf: init at 0-unstable-2025-07-26
Date: Thu, 31 Jul 2025 09:28:10 +0000
Message-ID: <426156.rc2244852530@nixpkgs.nixlore.dev>
In-Reply-To: <426156.patch.417827da0361@nixpkgs.nixlore.dev>
References: <426156@nixpkgs.nixlore.dev> <426156.patch.417827da0361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426156#discussion_r2244852530
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/eaf/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/eaf/package.nix
> @@ -0,0 +1,17 @@
> +{
> +  emacs-application-framework,
> +}:
> +
> +let
> +
> +  with-applications =

```suggestion
  withApplications =
```
Nix variables unrelated to upstream names should use camelCase.
