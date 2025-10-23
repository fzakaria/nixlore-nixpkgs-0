From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] macvim: 179 -> 181
Date: Thu, 23 Oct 2025 11:49:39 +0000
Message-ID: <454837.rc2454859238@nixpkgs.nixlore.dev>
In-Reply-To: <454837.patch.f20cb87b0a86@nixpkgs.nixlore.dev>
References: <454837@nixpkgs.nixlore.dev> <454837.patch.f20cb87b0a86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454837#discussion_r2454859238
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/macvim.nix b/pkgs/applications/editors/vim/macvim.nix
> @@ -71,14 +77,22 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      "--enable-perlinterp=dynamic"
>      "--enable-rubyinterp=dynamic"
>      "--enable-tclinterp=yes"
>      "--without-local-dir"
>      "--with-luajit"
>      "--with-lua-prefix=${luajit}"
> +  ]
> +  ++ optionals enablePython [

Maybe reorder things to only have one condition
