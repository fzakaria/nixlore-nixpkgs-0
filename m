From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs/README: explain better why to use a `passthru.updateScript`
Date: Sun, 02 Aug 2026 22:57:38 +0000
Message-ID: <545903.rc3700521000@nixpkgs.nixlore.dev>
In-Reply-To: <545903.patch.9ac8839b3b44@nixpkgs.nixlore.dev>
References: <545903@nixpkgs.nixlore.dev> <545903.patch.9ac8839b3b44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545903#discussion_r3700521000
X-GitHub-Login: jian-lin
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

I suggest we add simple placeholder documentation for these updaters _for now_ so that we can merge this PR and improve later.

Something like:

> `gitUpdater` is used to update git `src` to new tags.

> `unstableGitUpdater` is used to update git `src` to the latest commit.

> `genericUpdater` is used to implement other updaters.  `gitUpdater`, `directoryListingUpdater` and many more are implemented via it.
