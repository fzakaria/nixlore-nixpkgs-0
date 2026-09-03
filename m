From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] jetbrains.*: expose libdbm, general cleanups
Date: Thu, 03 Sep 2026 15:13:15 +0000
Message-ID: <553326.rc3925922615@nixpkgs.nixlore.dev>
In-Reply-To: <553326.patch.d31d4cc946cc@nixpkgs.nixlore.dev>
References: <553326@nixpkgs.nixlore.dev> <553326.patch.d31d4cc946cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553326#discussion_r3925922615
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/je/jetbrains-libdbm/libdbusmenu.nix b/pkgs/by-name/je/jetbrains-libdbm/libdbusmenu.nix
> @@ -0,0 +1,96 @@
> [...]
> +  pkg-config,
> +  stdenv,
> +  vala,
> +}:
> +# This is directly based on ../../li/libdbusmenu .
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "libdbusmenu-glib";
> +  version = "16.04.0-jetbrains-fork";

[`d8a49303`](https://github.com/Jetbrains/libdbusmenu/commit/d8a49303f908a272e6670b7cee65a2ba7c447875) was 18th of May, 2022.

Do we want:
```suggestion
  version = "16.04.0-jetbrains-fork-2022-05-18";
```
?
