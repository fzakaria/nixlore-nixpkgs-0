From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paqet: init at 1.0.0-alpha.13
Date: Fri, 06 Feb 2026 15:04:28 +0000
Message-ID: <487000.rc2774609528@nixpkgs.nixlore.dev>
In-Reply-To: <487000.patch.30247bdf3d44@nixpkgs.nixlore.dev>
References: <487000@nixpkgs.nixlore.dev> <487000.patch.30247bdf3d44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487000#discussion_r2774609528
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/paqet/package.nix b/pkgs/by-name/pa/paqet/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  lib,
> +  stdenv,
> +  buildGoModule,
> +  fetchFromGitHub,
> +  libpcap,
> +  installShellFiles,
> +}:
> +buildGoModule rec {

```suggestion
buildGoModule (finalAttrs: {
```
Should be preferred nowadays, #315337
