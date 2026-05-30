From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.reactive-nvim: init at unstable-2026-05-30
Date: Sat, 30 May 2026 17:34:55 +0000
Message-ID: <526045.rc3329076707@nixpkgs.nixlore.dev>
In-Reply-To: <526045.r4395699614@nixpkgs.nixlore.dev>
References: <526045@nixpkgs.nixlore.dev> <526045.r4395699614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526045#discussion_r3329076707
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/non-generated/reactive-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/reactive-nvim/default.nix
> @@ -0,0 +1,23 @@
> +{
> +  lib,
> +  vimUtils,
> +  fetchFromGitHub,
> +}:
> +vimUtils.buildVimPlugin {
> +  pname = "reactive.nvim";
> +  version = "unstable-2026-05-30";

Version must start with digit, see https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning
```suggestion
  version = "1.2.1-unstable-2026-05-30";
```
or you create an issue upstream to ask for new tag
