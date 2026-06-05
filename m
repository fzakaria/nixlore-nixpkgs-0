From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: don't use sha256 and non-sri hashes in user docs
Date: Fri, 05 Jun 2026 09:08:15 +0000
Message-ID: <522716.rc3361622339@nixpkgs.nixlore.dev>
In-Reply-To: <522716.rc3361552671@nixpkgs.nixlore.dev>
References: <522716@nixpkgs.nixlore.dev> <522716.rc3361552671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522716#discussion_r3361622339
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
> @@ -23,11 +23,11 @@
> [...]
> -    # latest commit of the stable channel and `nix-prefetch-url --unpack`
> -    # to compute its sha256 hash.
> +    # latest commit of the stable channel and `nix --extra-experimental-features nix-command store prefetch-file --unpack`
> +    # to compute its hash.
>      nixpkgs = builtins.fetchTarball {
>        url = "https://github.com/NixOS/nixpkgs/archive/c217913993d6.tar.gz";
> -      sha256 = "026mprs324330pfazlgbw987qmsa8ligglarvqbcxzig2kgw0lqg";
> +      hash = "sha256-D1PA3xQv/s4W3lnR9yJFSld8UOLr0a/cBWMQMXS+1Qg=";

Maybe, but that's not the point of the release notes, since they need to guide users when upgrading from a release to the next one.
