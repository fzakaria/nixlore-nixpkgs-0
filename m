From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pypy3Packages.fs: add missing required locale
Date: Sun, 30 Nov 2025 20:54:59 +0000
Message-ID: <466656.rc2574831379@nixpkgs.nixlore.dev>
In-Reply-To: <466656.rc2574825610@nixpkgs.nixlore.dev>
References: <466656@nixpkgs.nixlore.dev> <466656.rc2574825610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466656#discussion_r2574831379
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fs/default.nix b/pkgs/development/python-modules/fs/default.nix
> @@ -46,6 +47,7 @@ buildPythonPackage rec {
>      mock
>      psutil
>      pytestCheckHook
> +    glibcLocales

Done!
