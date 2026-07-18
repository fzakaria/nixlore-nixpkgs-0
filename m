From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] b4: expose misc/ source tree via passthru.src-misc & emacs & vim plugin
Date: Sat, 18 Jul 2026 22:22:44 +0000
Message-ID: <543347.rc3609303391@nixpkgs.nixlore.dev>
In-Reply-To: <543347.patch.536da04b8170@nixpkgs.nixlore.dev>
References: <543347@nixpkgs.nixlore.dev> <543347.patch.536da04b8170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543347#discussion_r3609303391
X-GitHub-Login: PerchunPak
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

If this is possible, the package should use `fetchgit` instead of `fetchPypi`. Not a blocker for this PR though
