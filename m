From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] timr-tui: init at 1.6.1
Date: Tue, 02 Dec 2025 20:11:27 +0000
Message-ID: <467073.rc2582645092@nixpkgs.nixlore.dev>
In-Reply-To: <467073.patch.e7f002afaa80@nixpkgs.nixlore.dev>
References: <467073@nixpkgs.nixlore.dev> <467073.patch.e7f002afaa80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467073#discussion_r2582645092
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/timr-tui/package.nix b/pkgs/by-name/ti/timr-tui/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  stdenv,
> +  rustPlatform,
> +  fetchFromGitHub,
> +  pkg-config,
> +  alsa-lib-with-plugins,
> +  alsa-plugins,
> +  pipewire,
> +  writableTmpDirAsHomeHook,

```suggestion
  writableTmpDirAsHomeHook,
  versionCheckHook,
  nix-update-script,
```
