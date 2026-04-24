From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.fff-nvim: 0.5.2 -> 0.6.4
Date: Fri, 24 Apr 2026 16:04:01 +0000
Message-ID: <513088.rc3138907233@nixpkgs.nixlore.dev>
In-Reply-To: <513088.patch.98e608cdc7d2@nixpkgs.nixlore.dev>
References: <513088@nixpkgs.nixlore.dev> <513088.patch.98e608cdc7d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513088#discussion_r3138907233
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/non-generated/fff-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/fff-nvim/default.nix
> @@ -5,24 +5,25 @@
>    nix-update-script,
>    openssl,
>    perl,
> -  zig_0_15,
> +  zig,
> +  git,

```suggestion
  gitMinimal,
```
