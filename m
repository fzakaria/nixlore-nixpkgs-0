From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cramjam: fix system libs
Date: Sun, 25 Oct 2026 16:40:18 +0000
Message-ID: <578844.rc4371551889@nixpkgs.nixlore.dev>
In-Reply-To: <578844.patch.5dc88bc74300@nixpkgs.nixlore.dev>
References: <578844@nixpkgs.nixlore.dev> <578844.patch.5dc88bc74300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578844#discussion_r4371551889
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cramjam/default.nix b/pkgs/development/python-modules/cramjam/default.nix
> @@ -4,6 +4,8 @@
>    fetchFromGitHub,
>    pyprojectVersionPatchHook,
>    rustPlatform,
> +  pkg-config,
> +  pkgs,

```suggestion
  zstd,
```
and I would inherit it in python-packages.nix
