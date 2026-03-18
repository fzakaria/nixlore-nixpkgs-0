From: "proux01" <proux01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.metarocq: 1.4.1 -> 1.5.1
Date: Wed, 18 Mar 2026 09:04:49 +0000
Message-ID: <498952.rc2951913695@nixpkgs.nixlore.dev>
In-Reply-To: <498952.patch.e498f56917cf@nixpkgs.nixlore.dev>
References: <498952@nixpkgs.nixlore.dev> <498952.patch.e498f56917cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498952#discussion_r2951913695
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/metarocq/default.nix b/pkgs/development/coq-modules/metarocq/default.nix
> @@ -4,6 +4,8 @@
>    single ? false,
>    coq,
>    equations,
> +  ExtLib,
> +  stdlib,

@4ever2 @mattam82 FWIW, these dependencies are not documented in https://github.com/MetaRocq/metarocq/blob/9.1/INSTALL.md
