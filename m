From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyfetch: 2.0.5 -> 2.1.0
Date: Fri, 05 Jun 2026 23:12:48 +0000
Message-ID: <528619.rc3365860501@nixpkgs.nixlore.dev>
In-Reply-To: <528619.patch.052f82e8116b@nixpkgs.nixlore.dev>
References: <528619@nixpkgs.nixlore.dev> <528619.patch.052f82e8116b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528619#discussion_r3365860501
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyfetch/package.nix b/pkgs/by-name/hy/hyfetch/package.nix
> @@ -81,6 +86,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>        isabelroses
>        nullcube
>        defelo
> +      Misaka13514
>      ];

`maintainers = with maintainers; [ ... Misaka13514 ];` will fail Nix evaluation if `Misaka13514` is not a defined attribute in the `maintainers` set. Please ensure this identifier exists (and matches the repository's maintainer attribute naming) before adding it here.
