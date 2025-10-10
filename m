From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages: migrate to by-name
Date: Fri, 10 Oct 2025 07:47:18 +0000
Message-ID: <449896.rc2418801543@nixpkgs.nixlore.dev>
In-Reply-To: <449896.patch.d872f492a19d@nixpkgs.nixlore.dev>
References: <449896@nixpkgs.nixlore.dev> <449896.patch.d872f492a19d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449896#discussion_r2418801543
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.gitignore b/.gitignore
> @@ -13,7 +13,7 @@ result-*
>  result
>  repl-result-*
>  tags
> -!pkgs/development/python-modules/result
> +!pkgs/development/python-modules/by-name/re/result

Let's move this change into the first commit - and migrate the result package manually in the first commit already.
