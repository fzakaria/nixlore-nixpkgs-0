From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrtag: init at 0.15.0
Date: Thu, 31 Jul 2025 06:49:37 +0000
Message-ID: <429725.rc2244503260@nixpkgs.nixlore.dev>
In-Reply-To: <429725.rc2244180657@nixpkgs.nixlore.dev>
References: <429725@nixpkgs.nixlore.dev> <429725.rc2244180657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429725#discussion_r2244503260
X-GitHub-Login: yzhou216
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

Yes, that's fine, but you should probably remove the first sentence of `longDescription` as it's identical to `description `.
