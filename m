From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] yaziPlugins: update on 2026-08-17
Date: Mon, 17 Aug 2026 11:18:57 +0000
Message-ID: <553590.rc3795880208@nixpkgs.nixlore.dev>
In-Reply-To: <553590.rc3795808613@nixpkgs.nixlore.dev>
References: <553590@nixpkgs.nixlore.dev> <553590.rc3795808613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553590#discussion_r3795880208
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yazi/plugins/yamb/default.nix b/pkgs/by-name/ya/yazi/plugins/yamb/default.nix
> @@ -5,7 +5,7 @@
>  }:
>  mkYaziPlugin {
>    pname = "yamb.yazi";
> -  version = "0-unstable-2026-08-11";

The latest commit is https://github.com/h-hg/yamb.yazi/commit/971b85862a1a2c5b8133da88b0dd4569adff296e, which was authored on 2026-08-08. The plugin was initialized with the wrong date (2026-08-11), so the update script fixed it when it ran.

Also see the [Nixpkgs documentation](https://github.com/NixOS/nixpkgs/blob/6aac65065239d4747508a7a41f64fefb507443fe/pkgs/README.md#versioning):

> - If a package is a commit from a repository without a version assigned, then the `version` attribute _should_ be the latest upstream version preceding that commit, followed by `-unstable-` and the date of the (fetched) commit.
  The date _must_ be in `"YYYY-MM-DD"` format.
>
>  Example: Given a project had its latest releases `2.2` in November 2021 and `3.0` in January 2022, a commit authored on March 15, 2022 for an upcoming bugfix release `2.2.1` would have `version = "2.2-unstable-2022-03-15"`.
