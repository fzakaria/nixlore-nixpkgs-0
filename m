From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.ghostel: build zig module
Date: Sun, 26 Apr 2026 14:21:23 +0000
Message-ID: <512390.rc3143615237@nixpkgs.nixlore.dev>
In-Reply-To: <512390.patch.eafb6980f9ce@nixpkgs.nixlore.dev>
References: <512390@nixpkgs.nixlore.dev> <512390.patch.eafb6980f9ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512390#discussion_r3143615237
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ghostel/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ghostel/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +    updateScript = nix-update-script { extraArgs = [ "--version=branch=main" ]; };
> +    inherit module;
> +  };
> +
> +  meta = {
> +    description = " Terminal emulator powered by libghostty ";
> +    maintainers = with lib.maintainers; [ vonfry ];
> +    license = lib.licenses.gpl3Only;

Their README says `GPL-3.0-or-later`.  Please verify.
