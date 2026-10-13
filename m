From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vim utils: remove some old warnings
Date: Tue, 13 Oct 2026 22:32:16 +0000
Message-ID: <572980.rc4264758425@nixpkgs.nixlore.dev>
In-Reply-To: <572980.rc4245356353@nixpkgs.nixlore.dev>
References: <572980@nixpkgs.nixlore.dev> <572980.rc4245356353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572980#discussion_r4264758425
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/utils/build-vim-plugin.nix b/pkgs/applications/editors/vim/plugins/utils/build-vim-plugin.nix
> @@ -6,7 +6,7 @@
>  }:
>  
>  {
> -  addRtp = drv: lib.warn "`addRtp` is deprecated, does nothing." drv;
> +  addRtp = drv: lib.throw "`addRtp` is deprecated, does nothing.";

done
