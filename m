From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] navidromePlugins.lyrics-plugin: 8.1.0 -> 9.2.0; navidromePlugins.build*: run tests
Date: Sun, 15 Nov 2026 15:41:40 +0000
Message-ID: <586076.rc4579049631@nixpkgs.nixlore.dev>
In-Reply-To: <586076.rc4579020211@nixpkgs.nixlore.dev>
References: <586076@nixpkgs.nixlore.dev> <586076.rc4579020211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586076#discussion_r4579049631
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/navidrome/plugins/build-go-plugin.nix b/pkgs/by-name/na/navidrome/plugins/build-go-plugin.nix
> @@ -22,16 +23,33 @@ lib.extendMkDerivation {
> [...]
> +          version
> +          src
> +          vendorHash
> +          ;
> +        doCheck = true;
> +        # We don't really care about the output of this build, but if dontBuild
> +        # is true tests are skipped as buildPhase contains getGoDirs()
> +        dontBuild = false;

Created https://github.com/NixOS/nixpkgs/issues/588638
