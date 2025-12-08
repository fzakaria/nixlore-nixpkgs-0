From: "redianthus" <redianthus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dune: move out of ocamlPackages
Date: Mon, 08 Dec 2025 14:23:55 +0000
Message-ID: <468883.rc2598835500@nixpkgs.nixlore.dev>
In-Reply-To: <468883.patch.72b918494c69@nixpkgs.nixlore.dev>
References: <468883@nixpkgs.nixlore.dev> <468883.patch.72b918494c69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468883#discussion_r2598835500
X-GitHub-Login: redianthus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/acgtk/package.nix b/pkgs/by-name/ac/acgtk/package.nix
> @@ -4,6 +4,7 @@
>    fetchFromGitLab,
>    fetchpatch,
>    ocamlPackages,
> +  dune_3,

```suggestion
  dune,
```
