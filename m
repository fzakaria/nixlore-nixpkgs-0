From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.fennel-vim: switch to maintained fork
Date: Tue, 14 Oct 2025 17:13:16 +0000
Message-ID: <451985.rc2429902710@nixpkgs.nixlore.dev>
In-Reply-To: <451985.rc2429894989@nixpkgs.nixlore.dev>
References: <451985@nixpkgs.nixlore.dev> <451985.rc2429894989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451985#discussion_r2429902710
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
> @@ -5074,14 +5074,14 @@ final: prev: {
>  
>    fennel-vim = buildVimPlugin {
>      pname = "fennel.vim";
> -    version = "2020-11-15";
> +    version = "2023-01-19";

I found another fork that seems to be actually maintained
https://github.com/micampe/fennel.vim/

Someone should add this to the doc, but it is not a blocker for us
