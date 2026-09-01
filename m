From: "ddogfoodd" <ddogfoodd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ty: 0.0.75 -> 0.0.77
Date: Tue, 01 Sep 2026 14:35:44 +0000
Message-ID: <558491.rc3905200629@nixpkgs.nixlore.dev>
In-Reply-To: <558491.rc3898202207@nixpkgs.nixlore.dev>
References: <558491@nixpkgs.nixlore.dev> <558491.rc3898202207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558491#discussion_r3905200629
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/ty/package.nix b/pkgs/by-name/ty/ty/package.nix
> @@ -72,6 +72,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
>  
>      # flaky: unmatched assertion: revealed: Literal[1]
>      "--skip=mdtest::generics/pep695/functions.md"
> +
> +    "--skip=unix::symlink_inside_project"

Thank you for caring about the PR quality!
