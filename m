From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] fetchFromGitProvider: init from fetchFromGitHub's implementation
Date: Mon, 15 Jun 2026 13:24:10 +0000
Message-ID: <531707.rc3413792218@nixpkgs.nixlore.dev>
In-Reply-To: <531707.patch.26aa6b1db629@nixpkgs.nixlore.dev>
References: <531707@nixpkgs.nixlore.dev> <531707.patch.26aa6b1db629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531707#discussion_r3413792218
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgithub/default.nix b/pkgs/build-support/fetchgithub/default.nix
> @@ -1,227 +1,114 @@
> [...]
> -    owner,
> -    repo,
> -    tag ? null,
> -    rev ? null,
> -    functionName ? "fetchFromGitHub",
> -    # TODO(@ShamrockLee): Add back after reconstruction with lib.extendMkDerivation
> -    # name ? repoRevToNameMaybe finalAttrs.repo (lib.revOrTag finalAttrs.revCustom finalAttrs.tag) "github",
> -    private ? false,

This feature used to work with Gitea/Forgejo/Codeberg.
