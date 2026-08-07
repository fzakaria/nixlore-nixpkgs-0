From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/trivial-builders: convert comments to doc-comments
Date: Fri, 07 Aug 2026 18:49:07 +0000
Message-ID: <550228.rc3738054218@nixpkgs.nixlore.dev>
In-Reply-To: <550228.patch.361c7e367edd@nixpkgs.nixlore.dev>
References: <550228@nixpkgs.nixlore.dev> <550228.patch.361c7e367edd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550228#discussion_r3738054218
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
> @@ -459,7 +459,7 @@ rec {
>        executable = true;
>      };
>  
> -  /*
> +  /**
>      TODO: Deduplicate this documentation.
>      More docs in doc/build-helpers/trivial-build-helpers.chapter.md
>      See https://nixos.org/manual/nixpkgs/unstable/#trivial-builder-symlinkJoin

These should be moved out of the doc-comment (into normal comments) to be consistent with the earlier examples above
