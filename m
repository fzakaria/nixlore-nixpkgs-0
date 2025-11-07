From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] brotli: 1.1.0 -> 1.2.0
Date: Fri, 07 Nov 2025 18:41:16 +0000
Message-ID: <459358.rc2504970299@nixpkgs.nixlore.dev>
In-Reply-To: <459358.rc2501622286@nixpkgs.nixlore.dev>
References: <459358@nixpkgs.nixlore.dev> <459358.rc2501622286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459358#discussion_r2504970299
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/brotli/default.nix b/pkgs/development/python-modules/brotli/default.nix
> @@ -1,38 +1,41 @@
> [...]
>    pyproject = true;
>  
> -  src = fetchFromGitHub {
> -    owner = "google";
> -    repo = "brotli";
> -    tag = "v${version}";
> -    hash = "sha256-U1vAupUthD5W0xvlOKdgm9MAVLqsVyZUaFdeLsDAbDM=";
> -    # .gitattributes is not correct or GitHub does not parse it correct and the archive is missing the test data

But then `fetchFromGitHub` wouldn't work even without `forceFetchGit = true`, would it?
