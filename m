From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] arf: init at 0.6.0
Date: Sun, 26 Apr 2026 20:14:27 +0000
Message-ID: <507808.rc3144094453@nixpkgs.nixlore.dev>
In-Reply-To: <507808.patch.18a3a82fa24f@nixpkgs.nixlore.dev>
References: <507808@nixpkgs.nixlore.dev> <507808.patch.18a3a82fa24f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507808#discussion_r3144094453
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arf/package.nix b/pkgs/by-name/ar/arf/package.nix
> @@ -0,0 +1,66 @@
> +{
> +  lib,
> +  rustPlatform,
> +  fetchFromGitHub,
> +  makeWrapper,
> +  R,
> +  glibcLocales ? null,

```suggestion
  glibcLocales,
```
