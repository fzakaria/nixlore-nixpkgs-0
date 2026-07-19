From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] b4: expose misc/ source tree via passthru.src-misc & emacs & vim plugin
Date: Sun, 19 Jul 2026 08:14:57 +0000
Message-ID: <543347.rc3610176554@nixpkgs.nixlore.dev>
In-Reply-To: <543347.patch.536da04b8170@nixpkgs.nixlore.dev>
References: <543347@nixpkgs.nixlore.dev> <543347.patch.536da04b8170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543347#discussion_r3610176554
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/b4/b4/package.nix b/pkgs/by-name/b4/b4/package.nix
> @@ -31,6 +32,14 @@ python3Packages.buildPythonApplication (finalAttrs: {
>      textual
>    ];
>  
> +  passthru = {
> +    src-misc = fetchgit {
> +      url = "https://git.kernel.org/pub/scm/utils/b4/b4.git";
> +      rev = "v${finalAttrs.version}";
> +      hash = "sha256-NjYL3RKQpjDkU98qbXyl/cvLTJYVAfIowm8E2Rg8AgI=";

I got a different hash `sha256-UkyWam1WWwIr6ANR5PVhmrWg8dNDWO1rwoaA/ELWaSY=`.  What's happening?
