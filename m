From: "ninelore" <ninelore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbz: init at 1.2.2
Date: Tue, 07 Apr 2026 03:44:56 +0000
Message-ID: <498106.rc3042751051@nixpkgs.nixlore.dev>
In-Reply-To: <498106.rc2973212407@nixpkgs.nixlore.dev>
References: <498106@nixpkgs.nixlore.dev> <498106.rc2973212407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498106#discussion_r3042751051
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qb/qbz/package.nix b/pkgs/by-name/qb/qbz/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    cargo-tauri.hook
> +    clang
> +    makeWrapper
> +    nodejs
> +    npmHooks.npmConfigHook
> +    pkg-config

~~Shouldnt `glib` go in `buildInputs`?~~

nvm was missing context
