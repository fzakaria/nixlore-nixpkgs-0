From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] prettier: Add official plugins
Date: Wed, 28 Oct 2026 14:11:18 +0000
Message-ID: <442943.rc4401612265@nixpkgs.nixlore.dev>
In-Reply-To: <442943.patch.9aafec5ca8a4@nixpkgs.nixlore.dev>
References: <442943@nixpkgs.nixlore.dev> <442943.patch.9aafec5ca8a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442943#discussion_r4401612265
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prettier/plugins/prettier/plugin-pug/default.nix b/pkgs/by-name/pr/prettier/plugins/prettier/plugin-pug/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +
> +  - https://nixos.org/manual/nixpkgs/stable/#javascript-pnpm
> +  - https://nixos.org/manual/nixpkgs/stable/#javascript-pnpm-fetcherVersion
> +*/
> +{
> +  fetchFromGitHub,
> +  nodejs,
> +  pnpm_9,

`pnpm_9` is no longer available. We should probably use Nixpkgs' default major version, `pnpm` instead, to minimise surprise.
