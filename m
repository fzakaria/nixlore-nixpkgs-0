From: "paotsaq" <paotsaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] doc/README: refactor and shorten
Date: Tue, 29 Sep 2026 11:58:57 +0000
Message-ID: <567803.rc4133140932@nixpkgs.nixlore.dev>
In-Reply-To: <567803.rc4123770023@nixpkgs.nixlore.dev>
References: <567803@nixpkgs.nixlore.dev> <567803.rc4123770023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567803#discussion_r4133140932
X-GitHub-Login: paotsaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/README.md b/doc/README.md
> @@ -1,561 +1,45 @@
> [...]
> -
> -```ShellSession
> -$ cd /path/to/nixpkgs
> -$ nix-build doc
> -```
> -
> -If the build succeeds, the manual will be in `./result/share/doc/nixpkgs/manual.html`.
> +The Nixpkgs manual is rendered by [nixos-render-docs](https://github.com/nixos/nixpkgs/tree/master/pkgs/by-name/ni/nixos-render-docs/) (sometimes abbreviated `nrd`) and its index is the `./nav.json` file.

Fixed this in the new revision! :)
