From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cspell: migrate from nodePackages
Date: Wed, 01 Oct 2025 22:08:13 +0000
Message-ID: <447840.rc2396021555@nixpkgs.nixlore.dev>
In-Reply-To: <447840.rc2396017187@nixpkgs.nixlore.dev>
References: <447840@nixpkgs.nixlore.dev> <447840.rc2396017187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447840#discussion_r2396021555
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cs/cspell/package.nix b/pkgs/by-name/cs/cspell/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +
> +    ln -s $out/lib/node_modules/cspell/bin.mjs $out/bin/cspell
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "A Spell Checker for Code";

Good catch, copied that from upstream.
