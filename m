From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emacsPackages.wile: init at 0-unstable-2025-03-27
Date: Tue, 18 Aug 2026 01:36:59 +0000
Message-ID: <552974.rc3800263364@nixpkgs.nixlore.dev>
In-Reply-To: <552974.patch.015a79dd3bce@nixpkgs.nixlore.dev>
References: <552974@nixpkgs.nixlore.dev> <552974.patch.015a79dd3bce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552974#discussion_r3800263364
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/wile/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/wile/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +  };
> +
> +  passthru.updateScript = unstableGitUpdater { };
> +
> +  meta = {
> +    homepage = "https://codeberg.org/rahguzar/wile";
> +    description = "Control iwd managed wifi devices from Emacs";
> +    license = lib.licenses.gpl3Only;

I asked upstream for license clarification in https://codeberg.org/rahguzar/wile/issues/3
