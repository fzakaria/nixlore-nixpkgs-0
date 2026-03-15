From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bcachefs-tools: 1.36.1 -> 1.37.1
Date: Sun, 15 Mar 2026 21:08:58 +0000
Message-ID: <500212.rc2937355377@nixpkgs.nixlore.dev>
In-Reply-To: <500212.patch.e17dcb297e4e@nixpkgs.nixlore.dev>
References: <500212@nixpkgs.nixlore.dev> <500212.patch.e17dcb297e4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500212#discussion_r2937355377
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bc/bcachefs-tools/package.nix b/pkgs/by-name/bc/bcachefs-tools/package.nix
> @@ -29,18 +29,18 @@
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "bcachefs-tools";
> -  version = "1.36.1";
> +  version = "1.37.0";

The PR description template requests a changelog link or a brief summary of upstream changes for package updates, but none is provided. Please add a link to the upstream release notes/changelog for `v1.37.0` (or summarize noteworthy changes) so reviewers can assess potential breaking changes.
