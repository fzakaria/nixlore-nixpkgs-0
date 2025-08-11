From: "thattemperature" <thattemperature@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.eaf-airshare: init at 0-unstable-2023-07-11
Date: Mon, 11 Aug 2025 12:35:19 +0000
Message-ID: <430639.rc2266592936@nixpkgs.nixlore.dev>
In-Reply-To: <430639.rc2250021554@nixpkgs.nixlore.dev>
References: <430639@nixpkgs.nixlore.dev> <430639.rc2250021554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430639#discussion_r2266592936
X-GitHub-Login: thattemperature
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/eaf-airshare/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/eaf-airshare/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +     "*.py")
> +  '';
> +
> +  passthru = {
> +    updateScript = unstableGitUpdater { };
> +    eafPythonDeps =
> +      ps: with ps; [
> +        pillow

okay.
