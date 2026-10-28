From: "S0AndS0" <S0AndS0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] prettier: Add official plugins
Date: Wed, 28 Oct 2026 22:29:21 +0000
Message-ID: <442943.rc4406757577@nixpkgs.nixlore.dev>
In-Reply-To: <442943.rc4401657525@nixpkgs.nixlore.dev>
References: <442943@nixpkgs.nixlore.dev> <442943.rc4401657525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442943#discussion_r4406757577
X-GitHub-Login: S0AndS0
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

This one is odd;

- https://github.com/prettier/plugin-xml/tags seems to stop at `v3.4.1`
- https://www.npmjs.com/package/@prettier/plugin-xml?activeTab=versions has latest version pointing to `v3.4.2`

... meanwhile, there are changes as recent as about a week ago to the `yarn.lock` file
