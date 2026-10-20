From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kconfig-lsp: init at 0.4.0
Date: Tue, 20 Oct 2026 22:58:46 +0000
Message-ID: <567214.rc4331221943@nixpkgs.nixlore.dev>
In-Reply-To: <567214.patch.1b039a086396@nixpkgs.nixlore.dev>
References: <567214@nixpkgs.nixlore.dev> <567214.patch.1b039a086396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567214#discussion_r4331221943
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kc/kconfig-lsp/package.nix b/pkgs/by-name/kc/kconfig-lsp/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  rustPlatform,
> +  fetchFromGitHub,
> +  pkgs,
> +}:
> +
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "kconfig-lsp";
> +  version = "0.2.0";

```suggestion
  version = "0.3.4";
```
and update the hash
