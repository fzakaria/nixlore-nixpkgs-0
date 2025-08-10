From: "thattemperature" <thattemperature@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.eaf-airshare: init at 0-unstable-2023-07-11
Date: Sun, 10 Aug 2025 07:48:03 +0000
Message-ID: <430639.rc2265161025@nixpkgs.nixlore.dev>
In-Reply-To: <430639.rc2250021554@nixpkgs.nixlore.dev>
References: <430639@nixpkgs.nixlore.dev> <430639.rc2250021554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430639#discussion_r2265161025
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

In fact, `qrcode.optional-dependencies.pil` does not work :-(

I think current code is good enough.
