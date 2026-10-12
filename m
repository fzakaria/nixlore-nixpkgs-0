From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vim utils: remove some old warnings
Date: Mon, 12 Oct 2026 06:54:43 +0000
Message-ID: <572980.rc4245356353@nixpkgs.nixlore.dev>
In-Reply-To: <572980.patch.d9a8d60b89ec@nixpkgs.nixlore.dev>
References: <572980@nixpkgs.nixlore.dev> <572980.patch.d9a8d60b89ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572980#discussion_r4245356353
X-GitHub-Login: mrcjkb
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

suggestion: "deprecated" implies something will be phased out. This has been phased out.


```suggestion
  addRtp = drv: lib.throw "`addRtp` has been removed, does nothing.";
```
