From: "ungeskriptet" <ungeskriptet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] itgmania: add new package scope for themes, update to 1.2.1
Date: Fri, 27 Mar 2026 12:32:57 +0000
Message-ID: <501591.rc3000736462@nixpkgs.nixlore.dev>
In-Reply-To: <501591.rc2997739468@nixpkgs.nixlore.dev>
References: <501591@nixpkgs.nixlore.dev> <501591.rc2997739468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501591#discussion_r3000736462
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/it/itgmania/themes/zmod-simply-love.nix b/pkgs/by-name/it/itgmania/themes/zmod-simply-love.nix
> @@ -0,0 +1,31 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "zmod-simply-love";
> +  version = "5.7.0-june-unstable-2025-09-27";
> +
> +  src = fetchFromGitHub {
> +    owner = "zarzob";
> +    repo = "Simply-Love-SM5";
> +    rev = "87b8e5db3452d54121d81554d720e498d20a18fc";

You're right, it makes more sense to use tag here. Thanks :)
