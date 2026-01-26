From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs: withEmacsPlus, patches for darwin
Date: Mon, 26 Jan 2026 23:44:18 +0000
Message-ID: <481563.rc2729702290@nixpkgs.nixlore.dev>
In-Reply-To: <481563.rc2728809684@nixpkgs.nixlore.dev>
References: <481563@nixpkgs.nixlore.dev> <481563.rc2728809684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481563#discussion_r2729702290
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

Currently, there is no darwin users in the Emacs maintainers.  Hopefully, a darwin Emacs user can step up in the future.

---

Just to be clear, [emacs-macport][1] is not related to [MacPorts][2].

[1]: https://github.com/jdtsmith/emacs-mac
[2]: https://www.macports.org/
