From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: don't use sha256 and non-sri hashes in user docs
Date: Thu, 21 May 2026 17:00:24 +0000
Message-ID: <522716.rc3282946032@nixpkgs.nixlore.dev>
In-Reply-To: <522716.patch.309d5c169b87@nixpkgs.nixlore.dev>
References: <522716@nixpkgs.nixlore.dev> <522716.patch.309d5c169b87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522716#discussion_r3282946032
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
> @@ -23,11 +23,11 @@
>      # Pinned Nixpkgs archive
>      #
>      # Use `curl -I https://channels.nixos.org/nixos-26.05` to get the
> -    # latest commit of the stable channel and `nix-prefetch-url --unpack`
> -    # to compute its sha256 hash.
> +    # latest commit of the stable channel and `nix store prefetch-file --unpack`

This might require `--extra-experimental-features nix-command` IIRC?
