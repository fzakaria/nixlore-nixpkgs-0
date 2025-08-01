From: "thattemperature" <thattemperature@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages.eaf: init at 0-unstable-2025-07-26
Date: Fri, 01 Aug 2025 07:33:14 +0000
Message-ID: <426156.rc2247209708@nixpkgs.nixlore.dev>
In-Reply-To: <426156.rc2244856809@nixpkgs.nixlore.dev>
References: <426156@nixpkgs.nixlore.dev> <426156.rc2244856809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426156#discussion_r2247209708
X-GitHub-Login: thattemperature
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/emacs-application-framework/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/emacs-application-framework/default.nix
> @@ -0,0 +1,132 @@
> [...]
> +    substituteInPlace eaf.el \
> +      --replace-fail "\"python.exe\" \"python3\"" \
> +                     "\"python.exe\" \"${pythonEnv.interpreter}\""
> +
> +    # This function call within "eval-when-compile" makes compilation failed
> +    substituteInPlace eaf.el \
> +      --replace-fail "(eaf-emacs-not-use-reparent-technology)" \
> +                     "nil"

The PR has been merged.
