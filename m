From: "tpansino" <tpansino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codex-acp: 0.13.0 -> 1.10.0
Date: Tue, 08 Sep 2026 22:41:13 +0000
Message-ID: <551944.rc3962915996@nixpkgs.nixlore.dev>
In-Reply-To: <551944.rc3948398126@nixpkgs.nixlore.dev>
References: <551944@nixpkgs.nixlore.dev> <551944.rc3948398126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551944#discussion_r3962915996
X-GitHub-Login: tpansino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codex-acp/package.nix b/pkgs/by-name/co/codex-acp/package.nix
> @@ -1,74 +1,59 @@
> [...]
> -  };
> -in
> -rustPlatform.buildRustPackage (finalAttrs: {
> +
> +buildNpmPackage (finalAttrs: {
>    pname = "codex-acp";
> -  version = "0.13.0";
> +  version = "1.7.0";

Updated, but I'm rather tired of having to do these version bumps on this PR. The upstream has released 3 new versions in the last week alone. I don't see how we can keep up for fast projects without some kind of automation.

I want to get this merged because it fixes the automated updates via r-ryantm. The PR has been open for one month now, any suggestions on how to get it pushed through?
