From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tt-burnin: 0.4.0 -> 0.4.4
Date: Sun, 04 Oct 2026 09:17:43 +0000
Message-ID: <569942.rc4176906973@nixpkgs.nixlore.dev>
In-Reply-To: <569942.rc4176876432@nixpkgs.nixlore.dev>
References: <569942@nixpkgs.nixlore.dev> <569942.rc4176876432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569942#discussion_r4176906973
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tt/tt-burnin/package.nix b/pkgs/by-name/tt/tt-burnin/package.nix
> @@ -1,27 +1,27 @@
> [...]
>    lib,
>    fetchFromGitHub,
> -  python3Packages,
> +  python313Packages,
>    versionCheckHook,
>  }:
> -python3Packages.buildPythonApplication (finalAttrs: {
> +python313Packages.buildPythonApplication (finalAttrs: {

Hi,

This is not related to this package only to `python3Packages.jsons` & `python3Packages.typish`

Best Regards
