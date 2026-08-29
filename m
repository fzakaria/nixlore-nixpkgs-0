From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ocamlPackages.kapla: init at 0.4.0
Date: Sat, 29 Aug 2026 14:09:02 +0000
Message-ID: <556069.rc3886781067@nixpkgs.nixlore.dev>
In-Reply-To: <556069.patch.b3f5352c7c60@nixpkgs.nixlore.dev>
References: <556069@nixpkgs.nixlore.dev> <556069.patch.b3f5352c7c60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556069#discussion_r3886781067
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/kapla/add-rresult-dependency.patch b/pkgs/development/ocaml-modules/kapla/add-rresult-dependency.patch
> @@ -0,0 +1,12 @@
> [...]
> +index 1c1e128..c3b53f8 100644
> +--- a/bin/dune
> ++++ b/bin/dune
> +@@ -7,6 +7,7 @@
> +   kapla_fs
> +   kapla_sqlite
> +   cmdliner
> ++  rresult

this dont seem specific to nixpkgs, maybe upstream this?
