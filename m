From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] open-web-calendar: 1.49 -> 1.51
Date: Tue, 07 Apr 2026 20:30:47 +0000
Message-ID: <507585.rc3047701279@nixpkgs.nixlore.dev>
In-Reply-To: <507585.patch.7c577fa670dc@nixpkgs.nixlore.dev>
References: <507585@nixpkgs.nixlore.dev> <507585.patch.7c577fa670dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507585#discussion_r3047701279
X-GitHub-Login: drupol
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

Can you please delete this file from `nixpkgs` and use the remote using `fetchpatch` ?
