From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ostree: 2025.7 -> 2026.1
Date: Sun, 19 Apr 2026 06:13:15 +0000
Message-ID: <426555.rc3106372529@nixpkgs.nixlore.dev>
In-Reply-To: <426555.patch.370452b08b79@nixpkgs.nixlore.dev>
References: <426555@nixpkgs.nixlore.dev> <426555.patch.370452b08b79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426555#discussion_r3106372529
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/os/ostree/package.nix b/pkgs/by-name/os/ostree/package.nix
> @@ -55,7 +55,7 @@ let
>  in
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "ostree";
> -  version = "2025.7";
> +  version = "2026.1";

The PR description links (release/compare) reference v2025.3, but this change bumps ostree to 2026.1. Please update the PR metadata/links so reviewers can easily validate the correct upstream release notes for 2026.1.
