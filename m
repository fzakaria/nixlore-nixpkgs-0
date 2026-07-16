From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bump version of pip-chill
Date: Thu, 16 Jul 2026 22:57:11 +0000
Message-ID: <542718.rc3599402082@nixpkgs.nixlore.dev>
In-Reply-To: <542718.patch.1683723ceb7f@nixpkgs.nixlore.dev>
References: <542718@nixpkgs.nixlore.dev> <542718.patch.1683723ceb7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542718#discussion_r3599402082
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pip-chill/default.nix b/pkgs/development/python-modules/pip-chill/default.nix
> @@ -16,8 +16,10 @@ buildPythonPackage rec {
>    src = fetchFromGitHub {
>      owner = "rbanffy";
>      repo = "pip-chill";
> -    tag = "v${version}";
> -    hash = "sha256-oWq3UWBL5nsCBUkaElashZKvm7pN3StJNubgU++8YFs=";
> +    # The release is tagged in PyPI but not in the git repo, so we have to use

Can we ask upstream to add the tag?
