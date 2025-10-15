From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] lomiri.*: Fix CMake 4 compat
Date: Wed, 15 Oct 2025 07:30:28 +0000
Message-ID: <450821.rc2431433787@nixpkgs.nixlore.dev>
In-Reply-To: <450821.rc2430176200@nixpkgs.nixlore.dev>
References: <450821@nixpkgs.nixlore.dev> <450821.rc2430176200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450821#discussion_r2431433787
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/process-cpp/package.nix b/pkgs/by-name/pr/process-cpp/package.nix
> @@ -2,6 +2,7 @@
>    lib,
>    stdenv,
>    fetchFromGitLab,
> +  fetchpatch2,

Emily is pushing for a revert of that documentation in https://github.com/NixOS/nixpkgs/pull/406131#issuecomment-3288561990, but as long as our documentation says `fetchpatch2` i won't block on this.
