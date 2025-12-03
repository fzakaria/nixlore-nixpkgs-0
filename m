From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.vscode-diff-nvim: move to non-generated
Date: Wed, 03 Dec 2025 16:54:36 +0000
Message-ID: <467493.rc2585909420@nixpkgs.nixlore.dev>
In-Reply-To: <467493.patch.292c2a02d67f@nixpkgs.nixlore.dev>
References: <467493@nixpkgs.nixlore.dev> <467493.patch.292c2a02d67f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467493#discussion_r2585909420
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/non-generated/vscode-diff-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/vscode-diff-nvim/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  lib,
> +  cmake,
> +  fetchFromGitHub,
> +  nix-update-script,
> +  vimUtils,
> +  vimPlugins,
> +}:
> +vimUtils.buildVimPlugin {

```suggestion
vimUtils.buildVimPlugin rec {
```
