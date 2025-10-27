From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Packaged SGLauncher and SGNotes from SGDE project(second try reforking the repo)
Date: Mon, 27 Oct 2025 15:37:22 +0000
Message-ID: <456028.rc2466156194@nixpkgs.nixlore.dev>
In-Reply-To: <456028.patch.45bccd7ab5f9@nixpkgs.nixlore.dev>
References: <456028@nixpkgs.nixlore.dev> <456028.patch.45bccd7ab5f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456028#discussion_r2466156194
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sg/sglauncher/package.nix b/pkgs/by-name/sg/sglauncher/package.nix
> @@ -0,0 +1,40 @@
> +{
> +  stdenv,
> +  fetchFromGitea,
> +  lib,
> +  pkgs,

```suggestion
  pkg-config,
  gtk3,
  wrapGAppsHook3,
```
