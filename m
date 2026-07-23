From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] b4: expose misc/ source tree via passthru.src-misc & emacs & vim plugin
Date: Thu, 23 Jul 2026 00:27:07 +0000
Message-ID: <543347.rc3634804207@nixpkgs.nixlore.dev>
In-Reply-To: <543347.rc3621007198@nixpkgs.nixlore.dev>
References: <543347@nixpkgs.nixlore.dev> <543347.rc3621007198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543347#discussion_r3634804207
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/b4-review-mode/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/b4-review-mode/package.nix
> @@ -0,0 +1,18 @@
> [...]
> +  b4,
> +  melpaBuild,
> +}:
> +melpaBuild {
> +  pname = "b4-review-mode";
> +  inherit (b4) version;
> +
> +  src = "${b4.src-misc}/misc/emacs";

done.
