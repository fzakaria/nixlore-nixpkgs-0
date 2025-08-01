From: "thattemperature" <thattemperature@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages.eaf: init at 0-unstable-2025-07-26
Date: Fri, 01 Aug 2025 04:08:41 +0000
Message-ID: <426156.rc2246853107@nixpkgs.nixlore.dev>
In-Reply-To: <426156.rc2244854489@nixpkgs.nixlore.dev>
References: <426156@nixpkgs.nixlore.dev> <426156.rc2244854489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426156#discussion_r2246853107
X-GitHub-Login: thattemperature
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/emacs-application-framework/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/emacs-application-framework/default.nix
> @@ -0,0 +1,132 @@
> [...]
> +  # Sub-applications in the framework
> +  enabledApps ? [ ],
> +}:
> +
> +let
> +
> +  appPythonDeps = builtins.map (item: item.passthru.pythonDeps) enabledApps;
> +  appOtherDeps = builtins.map (item: item.passthru.otherDeps) enabledApps;

fixed
