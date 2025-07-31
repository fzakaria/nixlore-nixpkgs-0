From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrtag: init at 0.15.0
Date: Thu, 31 Jul 2025 03:24:46 +0000
Message-ID: <429725.rc2244261304@nixpkgs.nixlore.dev>
In-Reply-To: <429725.rc2244180657@nixpkgs.nixlore.dev>
References: <429725@nixpkgs.nixlore.dev> <429725.rc2244180657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429725#discussion_r2244261304
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wr/wrtag/package.nix b/pkgs/by-name/wr/wrtag/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  vendorHash = "sha256-es6pfWw3NqKKV9jfsgQhEU6IbWeptqbP0yvum/BxOuI=";
> +
> +  meta = {
> +    description = "Fast automated music tagging and organization based on MusicBrainz";
> +    longDescription = ''
> +      Fast automated music tagging and organisation based on MusicBrainz.
> +      wrtag is similar to music tagging and organisation tools such as Beets and MusicBrainz Picard
> +      but aims to be simpler, more composable, and faster.

nixfmts (official nixpkgs formatter) default line lenght limit is 100
not sure if that can also be applied as a suggestion for multi line strings
but that is the reason for my line lenght choice
