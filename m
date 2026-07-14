From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] afew: 3.0.1 -> 4.0.1
Date: Tue, 14 Jul 2026 17:28:18 +0000
Message-ID: <541691.rc3581238281@nixpkgs.nixlore.dev>
In-Reply-To: <541691.rc3580938444@nixpkgs.nixlore.dev>
References: <541691@nixpkgs.nixlore.dev> <541691.rc3580938444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541691#discussion_r3581238281
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/af/afew/package.nix b/pkgs/by-name/af/afew/package.nix
> @@ -32,7 +32,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
>      chardet
>      dkimpy
>      notmuch
> -    setuptools
> +    setuptools_80

There is, it's already merged upstream. I'd like to get a release out today or tomorrow.
