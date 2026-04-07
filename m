From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] open-web-calendar: 1.49 -> 1.51
Date: Tue, 07 Apr 2026 21:15:19 +0000
Message-ID: <507585.rc3047907347@nixpkgs.nixlore.dev>
In-Reply-To: <507585.rc3047701279@nixpkgs.nixlore.dev>
References: <507585@nixpkgs.nixlore.dev> <507585.rc3047701279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507585#discussion_r3047907347
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mn/mnamer/package.nix b/pkgs/by-name/mn/mnamer/package.nix
> @@ -35,6 +35,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
>    patches = [
>      # https://github.com/jkwill87/mnamer/pull/291
>      ./cached_session_error.patch
> +    # https://github.com/jkwill87/mnamer/pull/333
> +    ./fix-requests-cache-version-check.patch

Unmerged PRs should be vendored: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#fetching-patches
