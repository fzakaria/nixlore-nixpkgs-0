From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs: withEmacsPlus, patches for darwin
Date: Tue, 27 Jan 2026 16:20:29 +0000
Message-ID: <481563.rc2732813749@nixpkgs.nixlore.dev>
In-Reply-To: <481563.rc2728809684@nixpkgs.nixlore.dev>
References: <481563@nixpkgs.nixlore.dev> <481563.rc2728809684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481563#discussion_r2732813749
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

I am not sure if ryan bot supports update of patches (with `emacs.version` unchanged).

Here are some info for the bot:
- https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#automatic-package-updates
- https://nix-community.org/update-bot/

I checked the history of emacs-plus patches and find that there are not much changes.  Maybe manual updates are enough?
