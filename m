From: "Swarsel" <Swarsel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages.calfw: init at 0-unstable-2025-05-02
Date: Tue, 19 Aug 2025 07:24:40 +0000
Message-ID: <434850.rc2284368767@nixpkgs.nixlore.dev>
In-Reply-To: <434850.rc2283824946@nixpkgs.nixlore.dev>
References: <434850@nixpkgs.nixlore.dev> <434850.rc2283824946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434850#discussion_r2284368767
X-GitHub-Login: Swarsel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/calfw/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/calfw/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +}:
> +
> +trivialBuild {
> +  pname = "calfw";
> +  version = "0-unstable-2025-05-02";
> +  src = fetchFromGitHub {
> +    owner = "haji-ali";
> +    repo = "emacs-calfw";

I think the fork might just lack discoverability since the maintainer (to my knowledge) never officially announced to take up maintainance of the package. However, I have been following the fork for some years and they are still regularly pushing patches, so it seems they are doing just that.

I will message the author of the fork whether they would want it added to MELPA; if yes, I will then continue to ping the original author and MELPA.
