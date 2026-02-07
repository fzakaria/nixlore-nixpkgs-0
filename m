From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs: withEmacsPlus, patches for darwin
Date: Sat, 07 Feb 2026 22:19:06 +0000
Message-ID: <481563.rc2778157126@nixpkgs.nixlore.dev>
In-Reply-To: <481563.rc2762817936@nixpkgs.nixlore.dev>
References: <481563@nixpkgs.nixlore.dev> <481563.rc2762817936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481563#discussion_r2778157126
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

:o :o I did not know that at all. good point! thanks for flagging.
