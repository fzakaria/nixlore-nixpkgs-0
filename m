From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] vimPlugins: update on 2026-08-17
Date: Mon, 17 Aug 2026 21:50:32 +0000
Message-ID: <553716.rc3799073627@nixpkgs.nixlore.dev>
In-Reply-To: <553716.rc3799009255@nixpkgs.nixlore.dev>
References: <553716@nixpkgs.nixlore.dev> <553716.rc3799009255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553716#discussion_r3799073627
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/non-generated/bitbake/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/bitbake/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +vimUtils.buildVimPlugin {
> +  pname = "bitbake";
> +  version = "6.0.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "openembedded";
> +    repo = "bitbake";
> +    tag = "yocto-6.0.2";

Indeed, that was explained in the PR desc... Sorry X)
