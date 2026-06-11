From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.copilot-cmp: patch deprecated function call
Date: Thu, 11 Jun 2026 20:42:34 +0000
Message-ID: <530820.rc3399051517@nixpkgs.nixlore.dev>
In-Reply-To: <530820.rc3398415196@nixpkgs.nixlore.dev>
References: <530820@nixpkgs.nixlore.dev> <530820.rc3398415196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530820#discussion_r3399051517
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -1014,6 +1014,7 @@ assertNoAdditions {
>  
>    copilot-cmp = super.copilot-cmp.overrideAttrs {
>      dependencies = [ self.copilot-lua ];
> +    patches = [ ./patches/copilot-cmp/fix-deprecated-function-call.patch ];

That URL may change on push, it is better to use https://github.com/zbirenbaum/copilot-cmp/commit/06430ebf99834ebc5d86c63816e409f4cb51fe79.diff?full_index=1
