From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs: withEmacsPlus, patches for darwin
Date: Tue, 27 Jan 2026 15:36:56 +0000
Message-ID: <481563.rc2732609101@nixpkgs.nixlore.dev>
In-Reply-To: <481563.rc2728809684@nixpkgs.nixlore.dev>
References: <481563@nixpkgs.nixlore.dev> <481563.rc2728809684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481563#discussion_r2732609101
X-GitHub-Login: hraban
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

fine by me, as far as the emacs-plus patches are concerned 👍 

I'd like some help on how to set this up so ryan bot can easily update it, though. I never quite figured out how to do that. Is the current setup enough or does it need special markup?

(Assuming I understand correctly that ryanbot is an auto updater which periodically scans upstream repos of pinned fetchers and creates PRs when upstream changes?)
