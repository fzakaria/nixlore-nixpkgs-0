From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages.calfw: init at 0-unstable-2025-05-02
Date: Tue, 19 Aug 2025 12:00:02 +0000
Message-ID: <434850.rc2285029207@nixpkgs.nixlore.dev>
In-Reply-To: <434850.rc2283824946@nixpkgs.nixlore.dev>
References: <434850@nixpkgs.nixlore.dev> <434850.rc2283824946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434850#discussion_r2285029207
X-GitHub-Login: jian-lin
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

Great!
