From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] corepack: init at 0.34.4
Date: Sat, 25 Oct 2025 13:59:39 +0000
Message-ID: <455502.rc2462822746@nixpkgs.nixlore.dev>
In-Reply-To: <455502.r3380009138@nixpkgs.nixlore.dev>
References: <455502@nixpkgs.nixlore.dev> <455502.r3380009138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455502#discussion_r2462822746
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/corepack/sqlite.patch b/pkgs/by-name/co/corepack/sqlite.patch
> @@ -0,0 +1,585 @@
> +Upstream uses better-sqlite3 for its tests as it needs to run the tests with

So everything also works without this patch? Then we shouldn't include it.
