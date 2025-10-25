From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] corepack: init at 0.34.4
Date: Sat, 25 Oct 2025 14:25:16 +0000
Message-ID: <455502.rc2462849134@nixpkgs.nixlore.dev>
In-Reply-To: <455502.rc2462822746@nixpkgs.nixlore.dev>
References: <455502@nixpkgs.nixlore.dev> <455502.rc2462822746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455502#discussion_r2462849134
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/corepack/sqlite.patch b/pkgs/by-name/co/corepack/sqlite.patch
> @@ -0,0 +1,585 @@
> +Upstream uses better-sqlite3 for its tests as it needs to run the tests with

No it's failing to build the dependency, see https://logs.ofborg.org/?key=nixos/nixpkgs.455502&attempt_id=7de8a323-2b97-4131-bd64-64a756b4527e
