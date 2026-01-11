From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildLuarocksPackage: enable strictDeps by default
Date: Sun, 11 Jan 2026 23:30:51 +0000
Message-ID: <478031.rc2680506825@nixpkgs.nixlore.dev>
In-Reply-To: <478031.patch.b81acec35890@nixpkgs.nixlore.dev>
References: <478031@nixpkgs.nixlore.dev> <478031.patch.b81acec35890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478031#discussion_r2680506825
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/non-generated/vim-clap/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/vim-clap/default.nix
> @@ -33,6 +33,8 @@ let
>      pname = "maple";
>      inherit version src meta;
>  
> +    strictDeps = false;

question: Do we want to add any notes on all of these "disables" ? Just something along the lines of why we disabled it
