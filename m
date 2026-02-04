From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs: withEmacsPlus, patches for darwin
Date: Wed, 04 Feb 2026 08:32:38 +0000
Message-ID: <481563.rc2762806362@nixpkgs.nixlore.dev>
In-Reply-To: <481563.patch.cad46f4fa366@nixpkgs.nixlore.dev>
References: <481563@nixpkgs.nixlore.dev> <481563.patch.cad46f4fa366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481563#discussion_r2762806362
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/sources.nix b/pkgs/applications/editors/emacs/sources.nix
> @@ -117,7 +162,10 @@ in
>          path = ./inhibit-lexical-cookie-warning-67916-30.patch;

We should apply `./inhibit-lexical-cookie-warning-67916-30.patch` to all Emacs variants: `emacs`, `emacs-plus`, `emacs-macport`, which can be done in a future PR.
