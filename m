From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs: withEmacsPlus, patches for darwin
Date: Wed, 04 Feb 2026 14:57:00 +0000
Message-ID: <481563.rc2764445766@nixpkgs.nixlore.dev>
In-Reply-To: <481563.rc2762817936@nixpkgs.nixlore.dev>
References: <481563@nixpkgs.nixlore.dev> <481563.rc2762817936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481563#discussion_r2764445766
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/sources.nix b/pkgs/applications/editors/emacs/sources.nix
> @@ -66,46 +95,62 @@ let
> [...]
> +            '';
> +            "plus" = ''
> +
> +              This is stock upstream Emacs, plus the patches from the
> +              homebrew-emacs-plus project.  It offers a wide range of extra
> +              functionality over regular Emacs package. Emacs+ intent is to give
> +              the most of ‘plus’ stuff by default, leaving only controversial
> +              options as opt-in.

The docstring is copied verbatim from the introduction of the readme https://github.com/d12frosted/homebrew-emacs-plus/#readme -- I assume it refers to features inside emacs, not Nix. I'd personally rather not editorialize their description of their own project if I can avoid it, but I'm happy to remove the entire blurb if that's better.
