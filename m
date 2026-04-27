From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.ghostel: build zig module
Date: Mon, 27 Apr 2026 13:46:45 +0000
Message-ID: <512390.rc3147746220@nixpkgs.nixlore.dev>
In-Reply-To: <512390.patch.eafb6980f9ce@nixpkgs.nixlore.dev>
References: <512390@nixpkgs.nixlore.dev> <512390.patch.eafb6980f9ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512390#discussion_r3147746220
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ghostel/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ghostel/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +}:
> +
> +let
> +  zig = zig_0_15;
> +
> +  pname = "ghostel";
> +
> +  version = "0.18.1-unstable-2026-04-24";

I would be good to update to the latest version.  The update itself can be used to test `passthru.updateScript`.

Do not forget to test the new version BTW.
