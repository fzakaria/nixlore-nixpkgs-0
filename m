From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.notmuch-nvim: init at 0.4.0
Date: Wed, 02 Sep 2026 19:48:35 +0000
Message-ID: <559197.rc3918020162@nixpkgs.nixlore.dev>
In-Reply-To: <559197.patch.5036baff3b16@nixpkgs.nixlore.dev>
References: <559197@nixpkgs.nixlore.dev> <559197.patch.5036baff3b16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559197#discussion_r3918020162
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
> @@ -12380,6 +12380,20 @@ final: prev: {
> [...]
> +    src = fetchFromGitHub {
> +      owner = "yousefakbar";
> +      repo = "notmuch.nvim";
> +      tag = "v0.4.0";
> +      hash = "sha256-A+vlH8fUNd3/lTH++sp90YXRqe3/uTxOTNw43CJQQyc=";
> +    };
> +    meta.homepage = "https://github.com/yousefakbar/notmuch.nvim/";
> +    meta.license = unfree;

You should add the license in the override (it is MIT)

https://github.com/yousefakbar/notmuch.nvim/#license

https://github.com/NixOS/nixpkgs/blob/058c7c546051d18591e9e63ea25e656f3e63be3f/pkgs/applications/editors/vim/plugins/overrides.nix#L158-L162
