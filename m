From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clasp-common-lisp: 2.7.0 -> 3.0.1
Date: Sat, 22 Aug 2026 23:02:29 +0000
Message-ID: <554892.rc3837221718@nixpkgs.nixlore.dev>
In-Reply-To: <554892.rc3827283780@nixpkgs.nixlore.dev>
References: <554892@nixpkgs.nixlore.dev> <554892.rc3827283780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554892#discussion_r3837221718
X-GitHub-Login: 7c6f434c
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

A good heuristic, but I think this PR does enough modernisation for this diff increase not to matter as much as unneeded reshuffling on a pure version bump with no real changes beyond version/hash.
