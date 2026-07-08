From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sail: 0.6.5 -> 0.6.6
Date: Wed, 08 Jul 2026 06:46:30 +0000
Message-ID: <539480.rc3541790048@nixpkgs.nixlore.dev>
In-Reply-To: <539480.patch.db2d4110bda9@nixpkgs.nixlore.dev>
References: <539480@nixpkgs.nixlore.dev> <539480.patch.db2d4110bda9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539480#discussion_r3541790048
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/sail/package.nix b/pkgs/by-name/sa/sail/package.nix
> @@ -11,16 +11,16 @@
>  
>  rustPlatform.buildRustPackage (finalAttrs: {
>    pname = "sail";
> -  version = "0.6.5";
> +  version = "0.6.6";

The PR description links to the v0.6.5 release changelog, but this PR updates Sail/pysail to 0.6.6. Please update the PR description to reference the 0.6.6 release notes (or clarify why 0.6.5 is intentional) to avoid reviewer confusion.
