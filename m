From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] lomiri.*: Fix CMake 4 compat
Date: Wed, 15 Oct 2025 07:25:35 +0000
Message-ID: <450821.rc2431420224@nixpkgs.nixlore.dev>
In-Reply-To: <450821.rc2430176200@nixpkgs.nixlore.dev>
References: <450821@nixpkgs.nixlore.dev> <450821.rc2430176200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450821#discussion_r2431420224
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/process-cpp/package.nix b/pkgs/by-name/pr/process-cpp/package.nix
> @@ -2,6 +2,7 @@
>    lib,
>    stdenv,
>    fetchFromGitLab,
> +  fetchpatch2,

https://github.com/NixOS/nixpkgs/blob/9927c825ded203fcb0c20418ecb9f128871e4076/pkgs/README.md#fetching-patches

> In the interest of keeping our maintenance burden and the size of Nixpkgs to a minimum, patches already merged upstream or published elsewhere *should* be retrieved using `fetchpatch2`:

Aware of the pitfalls, hence usage of `.diff` to get full indices.

> You do have `fetchpatch` in some other changed files...

Predating the change to the guideline / my awareness of the change.

Not a fan of `fetchpatch2` > `fetchpatch`, but it is what it is…
