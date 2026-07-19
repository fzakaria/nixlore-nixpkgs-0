From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] b4: expose misc/ source tree via passthru.src-misc & emacs & vim plugin
Date: Sun, 19 Jul 2026 07:53:38 +0000
Message-ID: <543347.rc3610147037@nixpkgs.nixlore.dev>
In-Reply-To: <543347.rc3609304613@nixpkgs.nixlore.dev>
References: <543347@nixpkgs.nixlore.dev> <543347.rc3609304613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543347#discussion_r3610147037
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/non-generated/b4-review-vim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/b4-review-vim/default.nix
> @@ -0,0 +1,18 @@
> [...]
> +  vimUtils,
> +  b4,
> +}:
> +vimUtils.buildVimPlugin {
> +  pname = "b4-review-vim";
> +  inherit (b4) version;
> +
> +  src = "${b4.src-misc}/misc/vim";

@fzakaria did you have a look at this?
