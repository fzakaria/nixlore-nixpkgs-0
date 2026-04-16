From: "rudenkornk" <rudenkornk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: update on 2026-04-15
Date: Thu, 16 Apr 2026 11:48:06 +0000
Message-ID: <510357.rc3092938729@nixpkgs.nixlore.dev>
In-Reply-To: <510357.rc3089762267@nixpkgs.nixlore.dev>
References: <510357@nixpkgs.nixlore.dev> <510357.rc3089762267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510357#discussion_r3092938729
X-GitHub-Login: rudenkornk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
> @@ -13116,12 +13103,12 @@ final: prev: {
> [...]
> +    version = "0-unstable-2026-04-04";
>      src = fetchFromGitHub {
>        owner = "salkin-mada";
>        repo = "openscad.nvim";
> -      rev = "a3533dee22bf1db5e3e0f04ba669a228364b53bf";
> -      hash = "sha256-ysvLVXx8P3NP8E7QRCFVT4aMTnhHo3KpW/AgRP0SYBs=";
> +      rev = "31c946cdc6895339ae523b9136a5017b0f7339aa";
> +      hash = "sha256-xmc9/g+tCWX8H1hm2BlKQsJKOUBCMQOFb7X0aKFMVoE=";

Hm.. Created a separate PR, which is supposed to be merged after this one.
https://github.com/NixOS/nixpkgs/pull/510565
