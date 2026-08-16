From: "johnhamelink" <johnhamelink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages.nix3: init at 0-unstable-2025-03-15
Date: Sun, 16 Aug 2026 20:35:51 +0000
Message-ID: <552973.rc3792763379@nixpkgs.nixlore.dev>
In-Reply-To: <552973.rc3792712978@nixpkgs.nixlore.dev>
References: <552973@nixpkgs.nixlore.dev> <552973.rc3792712978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552973#discussion_r3792763379
X-GitHub-Login: johnhamelink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/nix3/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/nix3/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  ];
> +
> +  passthru.updateScript = unstableGitUpdater { };
> +
> +  meta = {
> +    homepage = "https://github.com/emacs-twist/nix3.el";
> +    description = "Emacs interface to experimental commands of Nix";
> +    license = lib.licenses.lgpl21Only;

Sorted, thanks!
