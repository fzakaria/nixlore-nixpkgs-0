From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webdev: init at 3.8.1
Date: Mon, 16 Feb 2026 19:00:43 +0000
Message-ID: <491088.rc2813721708@nixpkgs.nixlore.dev>
In-Reply-To: <491088.patch.96471db37dd3@nixpkgs.nixlore.dev>
References: <491088@nixpkgs.nixlore.dev> <491088.patch.96471db37dd3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491088#discussion_r2813721708
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/webdev/package.nix b/pkgs/by-name/we/webdev/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +  pname = "webdev";
> +  version = "3.8.0";
> +
> +  # Fetch the whole monorepo
> +  src = fetchFromGitHub {
> +    owner = "dart-lang";
> +    repo = "webdev";
> +    rev = "webdev-v${version}";

```suggestion
    tag = "webdev-v${version}";
```
all of these PRs youve opened should be using tag instead (unless they're fetching a specific commit)

https://github.com/NixOS/nixpkgs/blob/master/doc/build-helpers/fetchers.chapter.md#fetchgit-fetchgit
