From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/README.md: add section on renaming packages
Date: Tue, 07 Apr 2026 10:33:02 +0000
Message-ID: <506335.rc3044408477@nixpkgs.nixlore.dev>
In-Reply-To: <506335.patch.59639b1b831a@nixpkgs.nixlore.dev>
References: <506335@nixpkgs.nixlore.dev> <506335.patch.59639b1b831a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506335#discussion_r3044408477
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -728,6 +728,56 @@ We use jbidwatcher as an example for a discontinued project here.
> [...]
> +To rename a package you need to make 2 PRs, one to `master` (or `staging`) and one to the current
> +release channel (latest `release-<year>-<month>` branch) to create a forward compatibility alias.
> +
> +### Master/Staging PR
> +
> +Rename the package e.g. by moving `pkgs/by-name/ol/old-name` to `pkgs/by-name/ne/new-name`.
> +
> +Add an alias to `pkgs/top-level/aliases.nix` like this

Or packageset specific alisases file
