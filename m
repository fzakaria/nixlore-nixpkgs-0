From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/README.md: add section on renaming packages
Date: Tue, 07 Apr 2026 18:37:14 +0000
Message-ID: <506335.rc3047127179@nixpkgs.nixlore.dev>
In-Reply-To: <506335.rc3044403906@nixpkgs.nixlore.dev>
References: <506335@nixpkgs.nixlore.dev> <506335.rc3044403906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506335#discussion_r3047127179
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -728,6 +728,56 @@ We use jbidwatcher as an example for a discontinued project here.
> [...]
> +  the older versions is the default version without a versioned reference (so `foo` is foo version
> +  1 and `foo_1` is not defined). We can't just make one of the newer versions the default version to
> +  not break compatibility, so we have to rename `foo` to `foo_1` first to warn people before we make
> +  `foo = foo_2`
> +- a package was packaged twice under different names -> drop one package and alias it to the other
> +- the package name doesn't fit current contributing guidelines e.g. by not being lowercase
> +
> +To rename a package you need to make 2 PRs, one to `master` (or `staging`) and one to the current

they do, when you change the pname too e.g.
- https://github.com/NixOS/nixpkgs/pull/488291
- https://github.com/NixOS/nixpkgs/pull/489737
