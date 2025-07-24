From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] glab: 1.61.0 -> 1.62.0, cleanup
Date: Thu, 24 Jul 2025 15:52:32 +0000
Message-ID: <426485.rc2228915431@nixpkgs.nixlore.dev>
In-Reply-To: <426485.rc2227938468@nixpkgs.nixlore.dev>
References: <426485@nixpkgs.nixlore.dev> <426485.rc2227938468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426485#discussion_r2228915431
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glab/package.nix b/pkgs/by-name/gl/glab/package.nix
> @@ -3,35 +3,49 @@
> [...]
>  
>    src = fetchFromGitLab {
>      owner = "gitlab-org";
>      repo = "cli";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-pouFnmHCfRFDy+MMbRI82o73jO8hRewHeXgGnJ4hnww=";
> +    hash = "sha256-+dXMlNc54i/vEwYV0YRKXrdWejcgfXFW+tFq3tf8TZY=";
> +    leaveDotGit = true;

Do you have an idea on how to retrieve the commit id without using `leaveDotGit` and without specifying it explicitly in the nix file ?
