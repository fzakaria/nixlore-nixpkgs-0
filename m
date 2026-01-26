From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs: withEmacsPlus, patches for darwin
Date: Mon, 26 Jan 2026 18:45:12 +0000
Message-ID: <481563.rc2728809684@nixpkgs.nixlore.dev>
In-Reply-To: <481563.patch.cad46f4fa366@nixpkgs.nixlore.dev>
References: <481563@nixpkgs.nixlore.dev> <481563.patch.cad46f4fa366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481563#discussion_r2728809684
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
> @@ -73,6 +74,8 @@
>    withCairo ? withX,
>    withCsrc ? true,
>    withDbus ? stdenv.hostPlatform.isLinux,
> +  # https://github.com/d12frosted/homebrew-emacs-plus
> +  withEmacsPlus ? false,

Not a darwin user, but I am curious about the difference between `emacs-macport` and `emacs.override { withEmacsPluse = true; }` and which one darwin Emacs users want to use more.
