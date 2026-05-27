From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] zellijPlugins: add more plugins
Date: Wed, 27 May 2026 20:24:55 +0000
Message-ID: <524984.rc3313635319@nixpkgs.nixlore.dev>
In-Reply-To: <524984@nixpkgs.nixlore.dev>
References: <524984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524984#discussion_r3313635319
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zellij/plugins/rust/tab-bar-indexed/default.nix b/pkgs/by-name/ze/zellij/plugins/rust/tab-bar-indexed/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  lib,
> +  rustPlatform,
> +  fetchFromGitHub,
> +
> +  _binary ? "tab-bar",
> +}:
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "zellij-${_binary}-indexed";

```suggestion
  pname = "zellij-tab-bar-indexed";
```
