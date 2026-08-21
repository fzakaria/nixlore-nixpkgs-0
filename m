From: "tree-sapii" <tree-sapii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clasp-common-lisp: 2.7.0 -> 3.0.1
Date: Fri, 21 Aug 2026 04:42:17 +0000
Message-ID: <554892.rc3827315465@nixpkgs.nixlore.dev>
In-Reply-To: <554892.rc3827283780@nixpkgs.nixlore.dev>
References: <554892@nixpkgs.nixlore.dev> <554892.rc3827283780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554892#discussion_r3827315465
X-GitHub-Login: tree-sapii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/clasp/default.nix b/pkgs/development/compilers/clasp/default.nix
> @@ -1,30 +1,38 @@
> [...]
> +  llvmPackages_22,
>    fetchzip,
> +  ninja,
>    sbcl,
>    pkg-config,
> -  fmt_9,
> +  writableTmpDirAsHomeHook,
> +  boost,

Yea I have been told to not enlarge diffs in past PRs by just moving existing stuff around ( left over from testing ), not sure how strict they are about it.
