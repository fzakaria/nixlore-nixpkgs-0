From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] prettier: Add official plugins
Date: Wed, 28 Oct 2026 14:14:50 +0000
Message-ID: <442943.rc4401657525@nixpkgs.nixlore.dev>
In-Reply-To: <442943.patch.bb2bd1deae70@nixpkgs.nixlore.dev>
References: <442943@nixpkgs.nixlore.dev> <442943.patch.bb2bd1deae70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442943#discussion_r4401657525
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prettier/plugins/prettier/plugin-xml/default.nix b/pkgs/by-name/pr/prettier/plugins/prettier/plugin-xml/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +  yarnInstallHook,
> +  ...
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "prettier-plugin-xml";
> +  packageName = "@prettier/plugin-xml";
> +  version = "3.4.2";

I think rev-specific versions are usually specified as `<previous released version>-unstable-YYYY-MM-DD`.
