From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-tuwunel: expose option for LDAP support
Date: Mon, 02 Mar 2026 10:18:08 +0000
Message-ID: <482356.rc2871584786@nixpkgs.nixlore.dev>
In-Reply-To: <482356.rc2798281864@nixpkgs.nixlore.dev>
References: <482356@nixpkgs.nixlore.dev> <482356.rc2798281864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482356#discussion_r2871584786
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/matrix-tuwunel/package.nix b/pkgs/by-name/ma/matrix-tuwunel/package.nix
> @@ -173,6 +175,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
>          inherit (finalAttrs) version;
>          package = matrix-tuwunel;
>        };
> +
> +      ldap = matrix-tuwunel.override {
> +        enableLdap = true;

Done.
