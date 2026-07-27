From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs/README: explain better why to use a `passthru.updateScript`
Date: Mon, 27 Jul 2026 14:18:47 +0000
Message-ID: <545903.rc3658039210@nixpkgs.nixlore.dev>
In-Reply-To: <545903.rc3653028448@nixpkgs.nixlore.dev>
References: <545903@nixpkgs.nixlore.dev> <545903.rc3653028448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545903#discussion_r3658039210
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -914,27 +914,37 @@ stdenv.mkDerivation {
> [...]
> +  extraArgs = [
> +    "--version-regex"
> +    "release-(.*)"
> +  ];
> +}
> +```
> +
> +In case the package is too complex for `nix-update` to handle automatically, you can set `passthru.updateScript` attribute to one of the following:

> I am strongly against this diff, which _encourages_ the usage `nix-update` over other updaters, such as in-tree ones like `unstableGitUpdater` and `gitUpdater`.

I agree it encourages this, and I understand the capabilities of `unstableGitUpdater` and `gitUpdater` over `nix-update`, but in 95% of the cases `nix-update` fits no? Would it satisfy you if I'll add a section to each of the updaters?
