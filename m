From: "nartsisss" <nartsisss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miro: init at 0.6.2
Date: Fri, 17 Oct 2025 04:16:46 +0000
Message-ID: <452790.rc2438310708@nixpkgs.nixlore.dev>
In-Reply-To: <452790.patch.bd8004d72646@nixpkgs.nixlore.dev>
References: <452790@nixpkgs.nixlore.dev> <452790.patch.bd8004d72646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452790#discussion_r2438310708
X-GitHub-Login: nartsisss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/miro/package.nix b/pkgs/by-name/mi/miro/package.nix
> @@ -0,0 +1,34 @@
> +{
> +  lib,
> +  rustPlatform,
> +  fetchFromGitHub,
> +  versionCheckHook,
> +  nix-update-script,

```suggestion
  nix-update-script,
  pkg-config,
  fontconfig,
```
