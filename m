From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcx: init at 0.2.7
Date: Fri, 15 May 2026 15:29:03 +0000
Message-ID: <510670.rc3249245000@nixpkgs.nixlore.dev>
In-Reply-To: <510670.rc3126716115@nixpkgs.nixlore.dev>
References: <510670@nixpkgs.nixlore.dev> <510670.rc3126716115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510670#discussion_r3249245000
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gc/gcx/package.nix b/pkgs/by-name/gc/gcx/package.nix
> @@ -0,0 +1,57 @@
> +{
> +  lib,
> +  buildGoModule,
> +  fetchFromGitHub,
> +  installShellFiles,
> +  stdenv,
> +  testers,

@asimpsom please remove this
