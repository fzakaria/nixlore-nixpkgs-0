From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.modus-themes-exporter: init at 0-unstable-2026-04-24
Date: Tue, 07 Jul 2026 01:17:19 +0000
Message-ID: <539106.rc3532965565@nixpkgs.nixlore.dev>
In-Reply-To: <539106.patch.0634617eb777@nixpkgs.nixlore.dev>
References: <539106@nixpkgs.nixlore.dev> <539106.patch.0634617eb777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539106#discussion_r3532965565
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/modus-themes-exporter/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/modus-themes-exporter/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  pname = "modus-themes-exporter";
> +  version = "0-unstable-2026-04-24";
> +
> +  src = fetchFromGitHub {
> +    owner = "protesilaos";
> +    repo = "modus-themes-exporter";
> +    rev = "a19c4b0f22d353afcd441fbbc6c0565858a86c9b";
> +    hash = "sha256-/PCCArQUV1uhhbOC3fqSuUkgDqc4+QlLubTtjx8/vGc=";

Since we automatically generate _all_ Emacs lisp pkgs from (non-)GNU(-devel) ELPA and MELPA in Nixpkgs, we try to minimize the number of manual packages.  New packages from those ELPAs will be available in Nixpkgs after the next [Emacs lisp pkgs bump][1] (and will be available in [emacs-overlay][2] after a few hours).

Could you ask upstream if they will release this package to one of those ELPAs?  If they will release it soon, we recommend waiting for that and not adding it as a manual package now.  If that will take some time or will not happen, we can merge this PR now.

[1]: https://github.com/NixOS/nixpkgs/pull/535032
[2]: https://github.com/nix-community/emacs-overlay/
