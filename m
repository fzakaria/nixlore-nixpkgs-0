From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs/README: explain better why to use a `passthru.updateScript`
Date: Tue, 04 Aug 2026 22:59:59 +0000
Message-ID: <545903.rc3716760951@nixpkgs.nixlore.dev>
In-Reply-To: <545903.rc3700521485@nixpkgs.nixlore.dev>
References: <545903@nixpkgs.nixlore.dev> <545903.rc3700521485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545903#discussion_r3716760951
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -913,107 +913,210 @@ stdenv.mkDerivation {
> [...]
> +
> +TODO...
> +
> +#### `gitUpdater`
> +
> +TODO...
> +
> +#### `unstableGitUpdater`

> There are some comments in the file of `unstableGitUpdater`: [`master`/pkgs/common-updater/unstable-updater.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/common-updater/unstable-updater.nix?rgh-link-date=2026-08-02T22%3A57%3A53Z)
> 
> Maybe we can move them here?

Good idea. Also applicable to `gitUpdater`. Will update the text for both of them once we maybe get another hopefully positive review for the structure suggested in this PR.
