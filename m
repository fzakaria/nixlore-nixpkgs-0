From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] materia-theme: reinit without gtk-engine-murrine
Date: Thu, 01 Oct 2026 18:20:26 +0000
Message-ID: <556957.rc4158902128@nixpkgs.nixlore.dev>
In-Reply-To: <556957.patch.1ba816482b50@nixpkgs.nixlore.dev>
References: <556957@nixpkgs.nixlore.dev> <556957.patch.1ba816482b50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556957#discussion_r4158902128
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/materia-theme-transparent/package.nix b/pkgs/by-name/ma/materia-theme-transparent/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  lib,
> +  fetchFromGitHub,
> +  materia-theme,
> +  dart-sass,
> +}:
> +materia-theme.overrideAttrs (old: {
> +  pname = "materia-theme-transparent";
> +  version = "0-unstable-2021-03-22";

The pinned rev is the branch head, dated 2021-05-10, and the repo has a `v20210322` tag, so this should be `20210322-unstable-2021-05-10`. That is what `nix-update --version=branch` produces.

```suggestion
  version = "20210322-unstable-2021-05-10";
```
