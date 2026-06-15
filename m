From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] fetchFromGitProvider: init from fetchFromGitHub's implementation
Date: Mon, 15 Jun 2026 20:22:22 +0000
Message-ID: <531707.rc3416337628@nixpkgs.nixlore.dev>
In-Reply-To: <531707.rc3413793211@nixpkgs.nixlore.dev>
References: <531707@nixpkgs.nixlore.dev> <531707.rc3413793211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531707#discussion_r3416337628
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgithub/default.nix b/pkgs/build-support/fetchgithub/default.nix
> @@ -1,227 +1,114 @@
> [...]
> -    tag ? null,
> -    rev ? null,
> -    functionName ? "fetchFromGitHub",
> -    # TODO(@ShamrockLee): Add back after reconstruction with lib.extendMkDerivation
> -    # name ? repoRevToNameMaybe finalAttrs.repo (lib.revOrTag finalAttrs.revCustom finalAttrs.tag) "github",
> -    private ? false,
> -    githubBase ? "github.com",
> -    varPrefix ? null,

It should have been fixed now. Please take a look.

BTW, the impure variables now uses `_GITEA_` instead of `_GITHUB_`. This probably requires a release note entry, and I'll find time to write one. (Suggestions are welcome.)
