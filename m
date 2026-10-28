From: "S0AndS0" <S0AndS0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] prettier: Add official plugins
Date: Wed, 28 Oct 2026 21:32:09 +0000
Message-ID: <442943.rc4406300943@nixpkgs.nixlore.dev>
In-Reply-To: <442943.rc4401593036@nixpkgs.nixlore.dev>
References: <442943@nixpkgs.nixlore.dev> <442943.rc4401593036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442943#discussion_r4406300943
X-GitHub-Login: S0AndS0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prettier/plugins/prettier/plugin-ruby/default.nix b/pkgs/by-name/pr/prettier/plugins/prettier/plugin-ruby/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +*/
> +{
> +  fetchFromGitHub,
> +  fetchYarnDeps,
> +  lib,
> +  nodejs,
> +  rubyPackages_4_0,
> +  ruby_4_0,

Defaulting it would probably be wiser as I think I remember my past self ran into issues when not being sufficiently explicit
