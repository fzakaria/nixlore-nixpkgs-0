From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.test2ref: 1.1.1 -> 1.2.3
Date: Mon, 27 Apr 2026 10:19:51 +0000
Message-ID: <513821.rc3146523429@nixpkgs.nixlore.dev>
In-Reply-To: <513821.rc3146119918@nixpkgs.nixlore.dev>
References: <513821@nixpkgs.nixlore.dev> <513821.rc3146119918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513821#discussion_r3146523429
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/test2ref/default.nix b/pkgs/development/python-modules/test2ref/default.nix
> @@ -2,22 +2,29 @@
> [...]
> +
> +  # build-system
>    pdm-backend,
> +
> +  # dependencies
>    binaryornot,
> +
> +  # tests

Moved it to another commit.
