From: "Swarsel" <Swarsel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages.calfw: init at 0-unstable-2025-05-02
Date: Tue, 19 Aug 2025 07:17:23 +0000
Message-ID: <434850.rc2284352426@nixpkgs.nixlore.dev>
In-Reply-To: <434850.rc2283806575@nixpkgs.nixlore.dev>
References: <434850@nixpkgs.nixlore.dev> <434850.rc2283806575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434850#discussion_r2284352426
X-GitHub-Login: Swarsel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/calfw/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/calfw/package.nix
> @@ -0,0 +1,28 @@
> +{
> +  lib,
> +  fetchFromGitHub,
> +  trivialBuild,
> +  howm,
> +}:
> +
> +trivialBuild {

While I noticed that other packages in the dir used `melpaBuild`, I assumed (confessing that I did not spend time to look at its source) that it was for packages in MELPA that needed special attention. `trivialBuild` just sounded more like a default, so that might be the reason?
