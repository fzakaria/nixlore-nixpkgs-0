From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcx: init at 0.2.7
Date: Thu, 16 Apr 2026 19:48:04 +0000
Message-ID: <510670.rc3095937479@nixpkgs.nixlore.dev>
In-Reply-To: <510670.patch.e03c858e5097@nixpkgs.nixlore.dev>
References: <510670@nixpkgs.nixlore.dev> <510670.patch.e03c858e5097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510670#discussion_r3095937479
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gc/gcx/package.nix b/pkgs/by-name/gc/gcx/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +  buildGo126Module,
> +  fetchFromGitHub,
> +  installShellFiles,
> +  stdenv,
> +  testers,
> +}:
> +
> +buildGo126Module (finalAttrs: {

```suggestion
buildGoModule (finalAttrs: {
```
does this need to be go 12.6 specifically? if so, disregard this comment, but we typically like to use `buildGoModule` unless there's a specific need to pin version
