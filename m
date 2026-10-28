From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] prettier: Add official plugins
Date: Wed, 28 Oct 2026 14:09:34 +0000
Message-ID: <442943.rc4401593036@nixpkgs.nixlore.dev>
In-Reply-To: <442943.patch.9aafec5ca8a4@nixpkgs.nixlore.dev>
References: <442943@nixpkgs.nixlore.dev> <442943.patch.9aafec5ca8a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442943#discussion_r4401593036
X-GitHub-Login: l0b0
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

Can we get away with using the current defaults instead? That is,

 
```suggestion
  rubyPackages,
  ruby,
```

We could also make those the defaults, instead, if anyone needs a different version:


```suggestion
  rubyPackages ? rubyPackages,
  ruby ? ruby,
```
