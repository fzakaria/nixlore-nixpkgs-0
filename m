From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mnamer: 2.6.0 -> 2.7.2; adopt
Date: Fri, 02 Oct 2026 22:10:00 +0000
Message-ID: <567513.rc4170236470@nixpkgs.nixlore.dev>
In-Reply-To: <567513.patch.05f389cc07ac@nixpkgs.nixlore.dev>
References: <567513@nixpkgs.nixlore.dev> <567513.patch.05f389cc07ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567513#discussion_r4170236470
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mn/mnamer/package.nix b/pkgs/by-name/mn/mnamer/package.nix
> @@ -32,15 +33,11 @@ python3Packages.buildPythonApplication (finalAttrs: {
>  
>    pythonRelaxDeps = true;
>  
> -  patches = [
> -    # https://github.com/jkwill87/mnamer/pull/291
> -    ./cached_session_error.patch
> -    # https://github.com/jkwill87/mnamer/pull/333
> -    ./fix-requests-cache-version-check.patch

please drop these patches from the tree if applicable
