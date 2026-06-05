From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] emacs31: init
Date: Fri, 05 Jun 2026 15:01:35 +0000
Message-ID: <528448.rc3363513701@nixpkgs.nixlore.dev>
In-Reply-To: <528448.patch.b95e7291f5f8@nixpkgs.nixlore.dev>
References: <528448@nixpkgs.nixlore.dev> <528448.patch.b95e7291f5f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528448#discussion_r3363513701
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/sources.nix b/pkgs/applications/editors/emacs/sources.nix
> @@ -105,6 +105,36 @@ let
> [...]
> +        name = "fix-off-by-one-mistake-80851-CVE-2026-6861.patch";
> +        url = "https://cgit.git.savannah.gnu.org/cgit/emacs.git/patch/?id=8f535370b9efbc91673b20c6987a5cae4f6dc562";
> +        hash = "sha256-ny44eIi8DUa9pQhVGzhGz4H6FXU4+ki86SITLXhkwpw=";
> +      })
> +      (builtins.path {
> +        name = "inhibit-lexical-cookie-warning-67916.patch";
> +        path = ./inhibit-lexical-cookie-warning-67916-30.patch;
> +      })

31 contains this patch: https://github.com/emacs-mirror/emacs/commit/52769368d7ec23421cde757a0b3dc7dcb4e35933

This patch should be removed.
